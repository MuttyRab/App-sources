package server

import (
	"crypto/rand"
	"encoding/hex"
	"net/http"
	"os"
	"path/filepath"
	"regexp"
	"strings"
	"time"
)

// Files a reply contains (an HTML page, a CSV…) can be opened straight away
// in the program Windows uses for them. Only kinds that open in a viewer
// are allowed: never scripts or programs that would run.
var openableExt = map[string]bool{
	"html": true, "htm": true, "svg": true, "txt": true, "md": true, "markdown": true, "csv": true, "tsv": true,
	"json": true, "xml": true, "log": true, "css": true, "yaml": true, "yml": true, "ini": true, "toml": true,
}

var unsafeName = regexp.MustCompile(`[^\w.\- ()]+`)

// safeFileName keeps a file name usable on Windows and inside its folder.
func safeFileName(name string) string {
	name = filepath.Base(strings.ReplaceAll(name, "\\", "/"))
	name = strings.TrimSpace(unsafeName.ReplaceAllString(name, "_"))
	name = strings.Trim(name, ". ")
	if name == "" {
		name = "file.txt"
	}
	if len(name) > 120 {
		ext := filepath.Ext(name)
		name = name[:120-len(ext)] + ext
	}
	return name
}

func (s *Server) filesDir() string {
	if s.cfg.FilesDir != "" {
		return s.cfg.FilesDir
	}
	return filepath.Join(s.cfg.Store.Root(), "files")
}

// handleOpenFile writes a file from a reply to RabAI's folder and opens it.
func (s *Server) handleOpenFile(w http.ResponseWriter, r *http.Request) {
	var req struct {
		Name    string `json:"name"`
		Content string `json:"content"`
	}
	if readJSON(r, &req) != nil {
		jsonError(w, 400, "invalid request")
		return
	}
	name := safeFileName(req.Name)
	ext := strings.ToLower(strings.TrimPrefix(filepath.Ext(name), "."))
	if !openableExt[ext] {
		jsonError(w, 400, "This kind of file can be downloaded but not opened from RabAI.")
		return
	}
	var b [6]byte
	rand.Read(b[:])
	dir := filepath.Join(s.filesDir(), hex.EncodeToString(b[:]))
	if err := os.MkdirAll(dir, 0o755); err != nil {
		jsonError(w, 500, err.Error())
		return
	}
	path := filepath.Join(dir, name)
	if err := os.WriteFile(path, []byte(req.Content), 0o644); err != nil {
		jsonError(w, 500, err.Error())
		return
	}
	if err := s.cfg.Native.OpenURL(path); err != nil {
		jsonError(w, 500, "Couldn't open the file: "+err.Error())
		return
	}
	writeJSON(w, map[string]any{"path": path})
}

// cleanFiles removes files opened from replies more than a day ago.
func (s *Server) cleanFiles() {
	entries, err := os.ReadDir(s.filesDir())
	if err != nil {
		return
	}
	for _, e := range entries {
		if info, err := e.Info(); err == nil && time.Since(info.ModTime()) > 24*time.Hour {
			os.RemoveAll(filepath.Join(s.filesDir(), e.Name()))
		}
	}
}
