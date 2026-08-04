package securityaudit

import (
	"context"
	"time"
)

type Cleaner interface {
	Cleanup(context.Context, time.Time) (int64, error)
}

type LogFunc func(string, ...any)

func RunRetention(ctx context.Context, cleaner Cleaner, retentionDays int, interval time.Duration, logf LogFunc) {
	if retentionDays <= 0 {
		return
	}
	if interval <= 0 {
		interval = 24 * time.Hour
	}
	cleanup := func() {
		cleanupCtx, cancel := context.WithTimeout(ctx, time.Minute)
		defer cancel()
		deleted, err := cleaner.Cleanup(cleanupCtx, time.Now().UTC().AddDate(0, 0, -retentionDays))
		if err != nil {
			logf("security audit retention cleanup failed: %v", err)
			return
		}
		if deleted > 0 {
			logf("security audit retention cleanup deleted %d events", deleted)
		}
	}
	cleanup()
	ticker := time.NewTicker(interval)
	defer ticker.Stop()
	for {
		select {
		case <-ctx.Done():
			return
		case <-ticker.C:
			cleanup()
		}
	}
}
