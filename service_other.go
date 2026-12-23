//go:build !windows

package main

import "net/http"

// On Unix, systemd handles process supervision; run as an ordinary executable.
func runService(_ *http.Server) (bool, error) { return false, nil }
