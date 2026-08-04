package securityaudit

import (
	"context"
	"errors"
	"strings"
	"sync"
	"testing"
	"time"
)

type fakeCleaner struct {
	mu      sync.Mutex
	cutoffs []time.Time
	err     error
}

func (cleaner *fakeCleaner) Cleanup(_ context.Context, before time.Time) (int64, error) {
	cleaner.mu.Lock()
	defer cleaner.mu.Unlock()
	cleaner.cutoffs = append(cleaner.cutoffs, before)
	return 2, cleaner.err
}

func TestRunRetentionCleansImmediatelyAndStops(t *testing.T) {
	ctx, cancel := context.WithCancel(context.Background())
	cleaner := &fakeCleaner{}
	done := make(chan struct{})
	go func() { RunRetention(ctx, cleaner, 180, time.Hour, t.Logf); close(done) }()
	time.Sleep(10 * time.Millisecond)
	cancel()
	select {
	case <-done:
	case <-time.After(time.Second):
		t.Fatal("retention worker did not stop")
	}
	cleaner.mu.Lock()
	defer cleaner.mu.Unlock()
	if len(cleaner.cutoffs) != 1 {
		t.Fatalf("cleanup calls = %d", len(cleaner.cutoffs))
	}
	want := time.Now().UTC().AddDate(0, 0, -180)
	if cleaner.cutoffs[0].Before(want.Add(-time.Minute)) || cleaner.cutoffs[0].After(want.Add(time.Minute)) {
		t.Fatalf("unexpected cutoff: %s", cleaner.cutoffs[0])
	}
}

func TestRunRetentionReportsCleanupErrors(t *testing.T) {
	ctx, cancel := context.WithCancel(context.Background())
	cleaner := &fakeCleaner{err: errors.New("database unavailable")}
	var message string
	RunRetention(contextWithImmediateCancel(ctx, cancel), cleaner, 30, time.Hour, func(format string, args ...any) { message = format })
	if !strings.Contains(message, "failed") {
		t.Fatalf("expected cleanup error log, got %q", message)
	}
}

func contextWithImmediateCancel(ctx context.Context, cancel context.CancelFunc) context.Context {
	go func() { time.Sleep(time.Millisecond); cancel() }()
	return ctx
}
