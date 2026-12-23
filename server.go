// Lunaria Smart Display: a lightweight, local-only-by-default HTTP server.
// Copyright 2026 Luis Manuel Fajardo Rivera / Lunaria Studio.
// See LICENSE for source usage terms.
package main

import (
	"bytes"
	"context"
	"embed"
	"flag"
	"fmt"
	"io/fs"
	"log"
	"mime"
	"net"
	"net/http"
	"os"
	"os/signal"
	"path"
	"strings"
	"syscall"
	"time"
)

// Embed only the public web assets, never the repository, docs, or secrets.
//
//go:embed dist
var webAssets embed.FS

const version = "11.0.0"
const defaultListen = "127.0.0.1:8787"

func init() {
	for extension, kind := range map[string]string{
		".html": "text/html; charset=utf-8", ".css": "text/css; charset=utf-8",
		".js": "application/javascript; charset=utf-8", ".webp": "image/webp",
		".mp4": "video/mp4", ".epub": "application/epub+zip",
	} {
		_ = mime.AddExtensionType(extension, kind)
	}
}

// appHandler intentionally serves only embedded files. Directory listings,
// dotfiles, traversal, non-HTTP read methods, and alternate roots are rejected.
func appHandler(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("X-Content-Type-Options", "nosniff")
	w.Header().Set("Referrer-Policy", "strict-origin-when-cross-origin")
	if r.Method != http.MethodGet && r.Method != http.MethodHead {
		w.Header().Set("Allow", "GET, HEAD")
		http.Error(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}
	name := strings.TrimPrefix(r.URL.Path, "/")
	if name == "" {
		name = "index.html"
	}
	if !fs.ValidPath(name) || name != path.Clean(name) || strings.ContainsAny(name, "\\:") {
		http.NotFound(w, r)
		return
	}
	for _, component := range strings.Split(name, "/") {
		if strings.HasPrefix(component, ".") {
			http.NotFound(w, r)
			return
		}
	}
	data, err := webAssets.ReadFile("dist/" + name)
	if err != nil {
		http.NotFound(w, r)
		return
	}
	if name == "index.html" {
		w.Header().Set("Cache-Control", "no-cache")
	} else {
		w.Header().Set("Cache-Control", "public, max-age=3600")
	}
	if kind := mime.TypeByExtension(path.Ext(name)); kind != "" {
		w.Header().Set("Content-Type", kind)
	}
	// ServeContent handles HTTP HEAD, byte ranges, and content lengths.
	http.ServeContent(w, r, name, time.Time{}, bytes.NewReader(data))
}

func main() {
	listenDefault := os.Getenv("LUNARIA_LISTEN")
	if listenDefault == "" {
		listenDefault = defaultListen
	}
	address := flag.String("listen", listenDefault, "Address and port; default 127.0.0.1:8787")
	printVersion := flag.Bool("version", false, "Print Lunaria version")
	flag.Parse()
	if *printVersion {
		fmt.Println("Lunaria Smart Display " + version)
		return
	}
	if _, _, err := net.SplitHostPort(*address); err != nil {
		log.Fatalf("Invalid listen address: %v", err)
	}
	server := &http.Server{
		Addr: *address, Handler: http.HandlerFunc(appHandler), ReadHeaderTimeout: 5 * time.Second,
		ReadTimeout: 10 * time.Second, WriteTimeout: 30 * time.Second, IdleTimeout: 30 * time.Second,
		MaxHeaderBytes: 16 << 10,
	}
	handled, err := runService(server)
	if err != nil {
		log.Fatal(err)
	}
	if handled {
		return
	}
	listener, err := net.Listen("tcp", server.Addr)
	if err != nil {
		log.Fatal(err)
	}
	log.Printf("Lunaria %s: http://%s/", version, listener.Addr())
	ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer stop()
	done := make(chan struct{})
	go func() {
		defer close(done)
		<-ctx.Done()
		shutdown, cancel := context.WithTimeout(context.Background(), 5*time.Second)
		defer cancel()
		_ = server.Shutdown(shutdown)
	}()
	if err := server.Serve(listener); err != nil && err != http.ErrServerClosed {
		log.Fatal(err)
	}
	stop()
	<-done
}
