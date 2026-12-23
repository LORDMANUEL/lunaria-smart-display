package main

import (
	"io"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
)

func TestEmbeddedApp(t *testing.T) {
	for _, name := range []string{"/", "/app.js", "/donghua-spring.webp", "/lunaria-demo.epub", "/vendor/three.min.js"} {
		req := httptest.NewRequest(http.MethodGet, name, nil)
		w := httptest.NewRecorder()
		appHandler(w, req)
		if w.Code != 200 || w.Body.Len() == 0 {
			t.Fatalf("%s: %d, %d bytes", name, w.Code, w.Body.Len())
		}
		if w.Header().Get("X-Content-Type-Options") != "nosniff" {
			t.Fatal("missing header")
		}
	}
}

func TestVideoRange(t *testing.T) {
	req := httptest.NewRequest(http.MethodGet, "/orbit-loop.mp4", nil)
	req.Header.Set("Range", "bytes=0-1023")
	w := httptest.NewRecorder()
	appHandler(w, req)
	if w.Code != 206 || w.Body.Len() != 1024 || !strings.HasPrefix(w.Header().Get("Content-Range"), "bytes 0-1023/") {
		t.Fatalf("range = %d, %d, %s", w.Code, w.Body.Len(), w.Header().Get("Content-Range"))
	}
}

func TestNoDirectoryListingOrTraversal(t *testing.T) {
	for _, path := range []string{"/vendor/", "/../LICENSE", "/%2e%2e/LICENSE", "/missing.html", "/.git/config", "/vendor%5c..%5cindex.html"} {
		w := httptest.NewRecorder()
		appHandler(w, httptest.NewRequest(http.MethodGet, path, nil))
		if w.Code != 404 {
			t.Fatalf("%s unexpectedly returned %d", path, w.Code)
		}
	}
}
func TestMethodsAndHEAD(t *testing.T) {
	w := httptest.NewRecorder()
	appHandler(w, httptest.NewRequest(http.MethodPost, "/", strings.NewReader("data")))
	if w.Code != 405 {
		t.Fatal(w.Code)
	}
	w = httptest.NewRecorder()
	appHandler(w, httptest.NewRequest(http.MethodHead, "/", nil))
	b, _ := io.ReadAll(w.Result().Body)
	if w.Code != 200 || len(b) != 0 {
		t.Fatal(w.Code, len(b))
	}
}
