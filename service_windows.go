//go:build windows

package main

import (
	"context"
	"errors"
	"net"
	"net/http"
	"time"

	"golang.org/x/sys/windows/svc"
)

const windowsServiceName = "LunariaSmartDisplay"

type lunariaService struct{ server *http.Server }

// Execute implements the Windows Service Control Manager lifecycle.
func (s *lunariaService) Execute(_ []string, requests <-chan svc.ChangeRequest, changes chan<- svc.Status) (bool, uint32) {
	changes <- svc.Status{State: svc.StartPending}
	listener, err := net.Listen("tcp", s.server.Addr)
	if err != nil {
		return true, 1
	}
	errCh := make(chan error, 1)
	go func() { errCh <- s.server.Serve(listener) }()
	current := svc.Status{State: svc.Running, Accepts: svc.AcceptStop | svc.AcceptShutdown}
	changes <- current
	for {
		select {
		case err := <-errCh:
			if err != nil && !errors.Is(err, http.ErrServerClosed) {
				return true, 2
			}
			return false, 0
		case request, ok := <-requests:
			if !ok {
				return false, 0
			}
			switch request.Cmd {
			case svc.Interrogate:
				changes <- current
			case svc.Stop, svc.Shutdown:
				changes <- svc.Status{State: svc.StopPending}
				ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
				_ = s.server.Shutdown(ctx)
				cancel()
				return false, 0
			}
		}
	}
}

// A portable double click/console invocation does not run under SCM.
func runService(server *http.Server) (bool, error) {
	isService, err := svc.IsWindowsService()
	if err != nil {
		return false, err
	}
	if !isService {
		return false, nil
	}
	return true, svc.Run(windowsServiceName, &lunariaService{server: server})
}
