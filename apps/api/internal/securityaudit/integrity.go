package securityaudit

import (
	"context"
	"sync"
	"time"
)

type Verifier interface {
	VerifyIntegrity(context.Context) (IntegrityResult, error)
}

type IntegrityStatus struct {
	Known         bool
	Valid         bool
	CheckedEvents int
	CheckedAt     time.Time
}

var integrityState struct {
	sync.RWMutex
	status IntegrityStatus
}

func ObserveIntegrity(result IntegrityResult) {
	integrityState.Lock()
	integrityState.status = IntegrityStatus{Known: true, Valid: result.Valid, CheckedEvents: result.CheckedEvents, CheckedAt: result.CheckedAt}
	integrityState.Unlock()
}

func CurrentIntegrityStatus() IntegrityStatus {
	integrityState.RLock()
	defer integrityState.RUnlock()
	return integrityState.status
}

func RunIntegrityMonitor(ctx context.Context, verifier Verifier, interval time.Duration, logf LogFunc) {
	if interval <= 0 {
		interval = 6 * time.Hour
	}
	verify := func() {
		verifyCtx, cancel := context.WithTimeout(ctx, time.Minute)
		defer cancel()
		result, err := verifier.VerifyIntegrity(verifyCtx)
		if err != nil {
			logf("security audit integrity verification failed: %v", err)
			return
		}
		ObserveIntegrity(result)
		if !result.Valid {
			logf("SECURITY ALERT: audit hash chain is invalid; first broken event=%s checked_events=%d", result.BrokenEventID, result.CheckedEvents)
		}
	}
	verify()
	ticker := time.NewTicker(interval)
	defer ticker.Stop()
	for {
		select {
		case <-ctx.Done():
			return
		case <-ticker.C:
			verify()
		}
	}
}
