// Package speech turns recordings into text with a local speech recognition
// model (for example Qwen3-ASR) run by a separate, small llama-server
// process. The process starts when dictation begins and stops after a few
// idle minutes, so it uses no memory while you type.
package speech

import (
	"bufio"
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"log"
	"mime/multipart"
	"net"
	"net/http"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
	"sync"
	"time"

	"rabai/internal/engine"
)

// Model is a speech recognition model: the GGUF and its audio add-on.
type Model struct {
	Path   string `json:"path"`
	MMProj string `json:"mmproj"`
	Name   string `json:"name"`
}

// Manager owns the speech engine process.
type Manager struct {
	exe     string
	logDir  string
	threads int

	mu   sync.Mutex
	cur  *proc
	last time.Time
	busy int

	// IdleStop stops the engine after this long unused.
	IdleStop time.Duration
}

type proc struct {
	cmd   *exec.Cmd
	stdin io.WriteCloser
	url   string
	model Model
	done  chan struct{}
	ready chan struct{}
	err   error
	tail  []string
	tmu   sync.Mutex
}

// New creates a manager that runs the llama-server at exe.
func New(exe, logDir string, threads int) *Manager {
	m := &Manager{exe: exe, logDir: logDir, threads: max(1, threads), IdleStop: 5 * time.Minute}
	go func() {
		for range time.Tick(30 * time.Second) {
			m.mu.Lock()
			idle := m.cur != nil && m.busy == 0 && time.Since(m.last) > m.IdleStop
			m.mu.Unlock()
			if idle {
				m.Stop()
			}
		}
	}()
	return m
}

// Stop ends the speech engine.
func (m *Manager) Stop() {
	m.mu.Lock()
	p := m.cur
	m.cur = nil
	m.mu.Unlock()
	stop(p)
}

func stop(p *proc) {
	if p == nil {
		return
	}
	if p.stdin != nil {
		io.WriteString(p.stdin, "cmd_router_to_child:exit\n")
		p.stdin.Close()
	}
	select {
	case <-p.done:
		return
	case <-time.After(2 * time.Second):
	}
	if p.cmd.Process != nil {
		p.cmd.Process.Kill()
	}
	<-p.done
}

// Warm starts loading the model in the background (when dictation begins),
// so the transcript is quick when the recording ends.
func (m *Manager) Warm(model Model) {
	go func() {
		if _, err := m.ensure(context.Background(), model); err != nil {
			log.Printf("speech: %v", err)
		}
	}()
}

func freePort() (int, error) {
	l, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		return 0, err
	}
	defer l.Close()
	return l.Addr().(*net.TCPAddr).Port, nil
}

// ensure returns a running engine for model, starting it if needed, and
// waits until it can answer.
func (m *Manager) ensure(ctx context.Context, model Model) (*proc, error) {
	m.mu.Lock()
	p := m.cur
	if p != nil && (p.model.Path != model.Path || p.model.MMProj != model.MMProj) {
		m.cur = nil
		m.mu.Unlock()
		stop(p)
		m.mu.Lock()
		p = nil
	}
	if p != nil {
		select {
		case <-p.done:
			m.cur, p = nil, nil
		default:
		}
	}
	if p == nil {
		var err error
		p, err = m.start(model)
		if err != nil {
			m.mu.Unlock()
			return nil, err
		}
		m.cur = p
	}
	m.last = time.Now()
	m.mu.Unlock()

	select {
	case <-p.ready:
		if p.err != nil {
			return nil, p.err
		}
		return p, nil
	case <-ctx.Done():
		return nil, ctx.Err()
	}
}

func (m *Manager) start(model Model) (*proc, error) {
	if _, err := os.Stat(m.exe); err != nil {
		return nil, errors.New("the speech engine is missing")
	}
	port, err := freePort()
	if err != nil {
		return nil, err
	}
	args := []string{
		"-m", model.Path, "--mmproj", model.MMProj,
		"--host", "127.0.0.1", "--port", strconv.Itoa(port),
		"--no-webui", "-np", "1", "-c", "8192", "-t", strconv.Itoa(m.threads),
		"-dev", "none", "-ngl", "0", "--log-colors", "off", "--no-log-timestamps",
	}
	logf, _ := os.Create(filepath.Join(m.logDir, "speech.log"))
	if logf != nil {
		fmt.Fprintf(logf, "%s %s\n\n", m.exe, strings.Join(args, " "))
	}
	cmd := exec.Command(m.exe, args...)
	cmd.Dir = filepath.Dir(m.exe)
	// As a router child the engine exits when RabAI closes its stdin.
	cmd.Env = append(os.Environ(), "LLAMA_SERVER_ROUTER_PORT=1")
	stdin, _ := cmd.StdinPipe()
	out, _ := cmd.StdoutPipe()
	cmd.Stderr = cmd.Stdout
	engine.PrepareCmd(cmd)
	if err := cmd.Start(); err != nil {
		if logf != nil {
			logf.Close()
		}
		return nil, fmt.Errorf("the speech engine couldn't start: %w", err)
	}
	engine.AfterStart(cmd)
	p := &proc{cmd: cmd, stdin: stdin, url: "http://127.0.0.1:" + strconv.Itoa(port), model: model, done: make(chan struct{}), ready: make(chan struct{})}
	go func() {
		sc := bufio.NewScanner(out)
		sc.Buffer(make([]byte, 64*1024), 4<<20)
		for sc.Scan() {
			line := sc.Text()
			if logf != nil {
				logf.WriteString(line + "\n")
			}
			p.tmu.Lock()
			if len(p.tail) > 40 {
				p.tail = p.tail[1:]
			}
			p.tail = append(p.tail, line)
			p.tmu.Unlock()
		}
	}()
	go func() {
		cmd.Wait()
		if logf != nil {
			logf.Close()
		}
		close(p.done)
	}()
	go func() {
		defer close(p.ready)
		client := &http.Client{Timeout: 2 * time.Second}
		deadline := time.Now().Add(3 * time.Minute)
		for time.Now().Before(deadline) {
			if resp, err := client.Get(p.url + "/health"); err == nil {
				resp.Body.Close()
				if resp.StatusCode == 200 {
					return
				}
			}
			select {
			case <-p.done:
				p.err = explain(p.lines())
				return
			case <-time.After(250 * time.Millisecond):
			}
		}
		p.err = errors.New("the speech model took too long to load")
	}()
	return p, nil
}

func (p *proc) lines() []string {
	p.tmu.Lock()
	defer p.tmu.Unlock()
	return append([]string(nil), p.tail...)
}

func explain(lines []string) error {
	low := strings.ToLower(strings.Join(lines, "\n"))
	switch {
	case strings.Contains(low, "out of memory") || strings.Contains(low, "failed to allocate"):
		return errors.New("not enough memory for the speech model")
	case strings.Contains(low, "audio input is not supported") || strings.Contains(low, "mmproj"):
		return errors.New("the speech model's audio add-on (mmproj) couldn't be loaded")
	}
	return errors.New("the speech engine stopped unexpectedly")
}

// Transcribe turns a WAV recording into text. language is a code such as
// "en", or "" to detect it.
func (m *Manager) Transcribe(ctx context.Context, model Model, wav []byte, language string) (string, error) {
	m.mu.Lock()
	m.busy++
	m.mu.Unlock()
	defer func() {
		m.mu.Lock()
		m.busy--
		m.last = time.Now()
		m.mu.Unlock()
	}()
	p, err := m.ensure(ctx, model)
	if err != nil {
		return "", err
	}
	return TranscribeAt(ctx, p.url, wav, language)
}

// TranscribeAt sends a WAV recording to an OpenAI-style transcription
// endpoint at base (any llama-server with an audio model).
func TranscribeAt(ctx context.Context, base string, wav []byte, language string) (string, error) {
	var body bytes.Buffer
	mw := multipart.NewWriter(&body)
	fw, _ := mw.CreateFormFile("file", "speech.wav")
	fw.Write(wav)
	mw.WriteField("model", "speech")
	mw.WriteField("response_format", "json")
	if language != "" {
		mw.WriteField("language", language)
	}
	mw.Close()
	ctx, cancel := context.WithTimeout(ctx, 5*time.Minute)
	defer cancel()
	req, err := http.NewRequestWithContext(ctx, "POST", base+"/v1/audio/transcriptions", &body)
	if err != nil {
		return "", err
	}
	req.Header.Set("Content-Type", mw.FormDataContentType())
	resp, err := http.DefaultClient.Do(req)
	if err != nil {
		return "", fmt.Errorf("the speech engine didn't respond: %w", err)
	}
	defer resp.Body.Close()
	raw, _ := io.ReadAll(io.LimitReader(resp.Body, 4<<20))
	var out struct {
		Text  string `json:"text"`
		Error *struct {
			Message string `json:"message"`
		} `json:"error"`
	}
	json.Unmarshal(raw, &out)
	if resp.StatusCode != 200 {
		if out.Error != nil && out.Error.Message != "" {
			return "", errors.New(out.Error.Message)
		}
		return "", fmt.Errorf("the speech engine answered %s", resp.Status)
	}
	return strings.TrimSpace(out.Text), nil
}

// LooksLikeSpeechModel reports whether a GGUF is a speech recognition model
// rather than a chat model, from its name.
func LooksLikeSpeechModel(name, fileName string) bool {
	s := strings.ToLower(name + " " + fileName)
	for _, k := range []string{"-asr", "_asr", " asr", "asr-", "asr_", "speech-to-text", "transcribe"} {
		if strings.Contains(s, k) {
			return true
		}
	}
	return false
}
