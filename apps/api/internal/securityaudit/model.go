package securityaudit

import "time"

type EventInput struct {
	EventType string
	Outcome   string
	Action    string
	ActorID   string
	ClientIP  string
	RequestID string
	Details   map[string]any
}

type Event struct {
	ID         string         `json:"id"`
	EventType  string         `json:"eventType"`
	Outcome    string         `json:"outcome"`
	Action     string         `json:"action"`
	ActorID    string         `json:"actorId,omitempty"`
	ActorEmail string         `json:"actorEmail,omitempty"`
	ClientIP   string         `json:"clientIp"`
	RequestID  string         `json:"requestId"`
	Details    map[string]any `json:"details"`
	CreatedAt  time.Time      `json:"createdAt"`
}

type ListFilter struct {
	EventType string
	Outcome   string
	Limit     int
	Offset    int
}

type Page struct {
	Items  []Event `json:"items"`
	Total  int     `json:"total"`
	Limit  int     `json:"limit"`
	Offset int     `json:"offset"`
}

type IntegrityResult struct {
	Valid         bool      `json:"valid"`
	CheckedEvents int       `json:"checkedEvents"`
	BrokenEventID string    `json:"brokenEventId,omitempty"`
	CheckedAt     time.Time `json:"checkedAt"`
}
