package pathway

import "time"

type Pathway struct {
	ID               string    `json:"id"`
	Code             string    `json:"code"`
	Name             string    `json:"name"`
	Category         string    `json:"category"`
	Description      string    `json:"description"`
	InputCompounds   []string  `json:"inputCompounds"`
	OutputCompounds  []string  `json:"outputCompounds"`
	ExternalDatabase string    `json:"externalDatabase"`
	ExternalID       string    `json:"externalId"`
	SourceURL        string    `json:"sourceUrl"`
	EvidenceSummary  string    `json:"evidenceSummary"`
	Status           string    `json:"status"`
	CreatedAt        time.Time `json:"createdAt"`
	UpdatedAt        time.Time `json:"updatedAt"`
}

type Input struct {
	Code             string   `json:"code" binding:"required,max=120"`
	Name             string   `json:"name" binding:"required,max=255"`
	Category         string   `json:"category"`
	Description      string   `json:"description"`
	InputCompounds   []string `json:"inputCompounds"`
	OutputCompounds  []string `json:"outputCompounds"`
	ExternalDatabase string   `json:"externalDatabase"`
	ExternalID       string   `json:"externalId"`
	SourceURL        string   `json:"sourceUrl" binding:"omitempty,url"`
	EvidenceSummary  string   `json:"evidenceSummary"`
	Status           string   `json:"status" binding:"required,oneof=draft pending_review published archived"`
}

type ProjectLink struct {
	Pathway
	Role  string `json:"role"`
	Notes string `json:"notes"`
}

type LinkInput struct {
	PathwayID string `json:"pathwayId" binding:"required,uuid"`
	Role      string `json:"role" binding:"required,oneof=primary supporting candidate"`
	Notes     string `json:"notes"`
}
