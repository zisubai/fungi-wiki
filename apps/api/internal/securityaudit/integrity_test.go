package securityaudit

import (
	"context"
	"strings"
	"testing"
	"time"
)

type fakeVerifier struct{ result IntegrityResult }

func (verifier fakeVerifier) VerifyIntegrity(context.Context) (IntegrityResult, error) {
	return verifier.result, nil
}

func TestRunIntegrityMonitorChecksImmediatelyAndReportsInvalidChain(t *testing.T) {
	ctx, cancel := context.WithCancel(context.Background())
	result := IntegrityResult{Valid: false, CheckedEvents: 7, BrokenEventID: "broken", CheckedAt: time.Now().UTC()}
	logMessages := make(chan string, 1)
	done := make(chan struct{})
	go func() {
		RunIntegrityMonitor(ctx, fakeVerifier{result: result}, time.Hour, func(format string, _ ...any) { logMessages <- format })
		close(done)
	}()
	var message string
	select {
	case message = <-logMessages:
	case <-time.After(time.Second):
		t.Fatal("integrity monitor did not run immediately")
	}
	cancel()
	<-done
	status := CurrentIntegrityStatus()
	if !status.Known || status.Valid || status.CheckedEvents != 7 || !strings.Contains(message, "SECURITY ALERT") {
		t.Fatalf("unexpected integrity status/log: %+v %q", status, message)
	}
}
