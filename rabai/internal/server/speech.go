package server

import (
	"context"
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"os"
	"path/filepath"
	"strings"
	"time"

	"rabai/internal/gguf"
	"rabai/internal/models"
	"rabai/internal/speech"
)

// The speech recognition model RabAI recommends for older PCs.
var recommendedSpeech = map[string]any{
	"name":   "Qwen3-ASR 0.6B",
	"size":   "1 GB",
	"model":  "https://huggingface.co/ggml-org/Qwen3-ASR-0.6B-GGUF/resolve/main/Qwen3-ASR-0.6B-Q8_0.gguf",
	"mmproj": "https://huggingface.co/ggml-org/Qwen3-ASR-0.6B-GGUF/resolve/main/mmproj-Qwen3-ASR-0.6B-Q8_0.gguf",
	"page":   "https://huggingface.co/ggml-org/Qwen3-ASR-0.6B-GGUF",
}

func (s *Server) speechModel() *speech.Model {
	raw, _ := s.cfg.Store.ReadJSON("speech.json")
	if raw == nil {
		return nil
	}
	var m speech.Model
	if json.Unmarshal(raw, &m) != nil || m.Path == "" {
		return nil
	}
	return &m
}

// setSpeechModel checks that path is a speech model with its audio add-on
// and makes it the one used for dictation.
func (s *Server) setSpeechModel(path string) (*speech.Model, error) {
	info, err := gguf.ReadInfo(path)
	if err != nil {
		return nil, errors.New("This file isn't a GGUF model.")
	}
	if info.Type == "mmproj" {
		return nil, errors.New("This is the audio add-on (mmproj). Choose the main speech model file; RabAI pairs the add-on automatically.")
	}
	mm := models.PairMMProj(path)
	if mm == "" {
		return nil, errors.New("The speech model's audio add-on (a file starting with mmproj-) wasn't found next to it. Download it into the same folder.")
	}
	name := info.Name
	if name == "" {
		name = strings.TrimSuffix(filepath.Base(path), filepath.Ext(path))
	}
	m := &speech.Model{Path: path, MMProj: mm, Name: name}
	b, _ := json.Marshal(m)
	if err := s.cfg.Store.WriteJSON("speech.json", b); err != nil {
		return nil, err
	}
	s.publish("speech", nil)
	return m, nil
}

// isSpeechFile reports whether a GGUF should be used for dictation rather
// than chat.
func isSpeechFile(path string) bool {
	if !strings.EqualFold(filepath.Ext(path), ".gguf") {
		return false
	}
	info, err := gguf.ReadInfo(path)
	if err != nil || info.Type == "mmproj" {
		return false
	}
	return speech.LooksLikeSpeechModel(info.Name, filepath.Base(path))
}

func (s *Server) handleSpeech(w http.ResponseWriter, r *http.Request) {
	m := s.speechModel()
	out := map[string]any{"recommended": recommendedSpeech, "available": s.cfg.Speech != nil}
	if m != nil {
		_, e1 := os.Stat(m.Path)
		_, e2 := os.Stat(m.MMProj)
		out["model"] = m
		out["ready"] = e1 == nil && e2 == nil
	}
	out["chatAudio"] = s.chatHasAudio()
	writeJSON(w, out)
}

func (s *Server) handleSpeechAction(w http.ResponseWriter, r *http.Request) {
	var req struct {
		Action string `json:"action"` // pick | remove | warm
	}
	readJSON(r, &req)
	switch req.Action {
	case "pick":
		p, err := s.cfg.Native.PickModelFile()
		if err != nil {
			jsonError(w, 500, err.Error())
			return
		}
		if p == "" {
			writeJSON(w, map[string]any{"cancelled": true})
			return
		}
		m, err := s.setSpeechModel(p)
		if err != nil {
			jsonError(w, 422, err.Error())
			return
		}
		writeJSON(w, map[string]any{"model": m})
	case "remove":
		os.Remove(filepath.Join(s.cfg.Store.Root(), "speech.json"))
		if s.cfg.Speech != nil {
			s.cfg.Speech.Stop()
		}
		s.publish("speech", nil)
		writeJSON(w, map[string]any{"ok": true})
	case "warm":
		if m := s.speechModel(); m != nil && s.cfg.Speech != nil {
			s.cfg.Speech.Warm(*m)
		}
		writeJSON(w, map[string]any{"ok": true})
	default:
		jsonError(w, 400, "unknown action")
	}
}

// chatHasAudio reports whether the loaded chat model can listen (it can
// then transcribe when no speech model is set up).
func (s *Server) chatHasAudio() bool {
	base := s.cfg.Engine.BaseURL()
	if base == "" {
		return false
	}
	client := &http.Client{Timeout: 2 * time.Second}
	resp, err := client.Get(base + "/props")
	if err != nil {
		return false
	}
	defer resp.Body.Close()
	var p struct {
		Modalities struct {
			Audio bool `json:"audio"`
		} `json:"modalities"`
	}
	json.NewDecoder(resp.Body).Decode(&p)
	return p.Modalities.Audio
}

func (s *Server) handleTranscribe(w http.ResponseWriter, r *http.Request) {
	wav, err := io.ReadAll(io.LimitReader(r.Body, 64<<20))
	if err != nil || len(wav) < 44 {
		jsonError(w, 400, "empty recording")
		return
	}
	lang := r.URL.Query().Get("lang")
	ctx := r.Context()
	var text string
	switch m := s.speechModel(); {
	case m != nil && s.cfg.Speech != nil:
		text, err = s.cfg.Speech.Transcribe(ctx, *m, wav, lang)
	case s.chatHasAudio():
		text, err = speech.TranscribeAt(ctx, s.cfg.Engine.BaseURL(), wav, lang)
	default:
		jsonError(w, 409, "No speech model is set up. Add one in Settings → Speech.")
		return
	}
	if err != nil {
		if errors.Is(err, context.Canceled) {
			return
		}
		jsonError(w, 500, "Couldn't turn the recording into text: "+err.Error())
		return
	}
	writeJSON(w, map[string]any{"text": text})
}
