package speciesprofile

import "time"

type Profile struct {
	SpeciesID       string     `json:"speciesId"`
	TaxonomySummary string     `json:"taxonomySummary"`
	Morphology      string     `json:"morphology"`
	Physiology      string     `json:"physiology"`
	Ecology         string     `json:"ecology"`
	ResearchValue   string     `json:"researchValue"`
	SafetyNotes     string     `json:"safetyNotes"`
	GenomeURL       string     `json:"genomeUrl"`
	CuratedLevel    string     `json:"curatedLevel"`
	ReviewedAt      *time.Time `json:"reviewedAt,omitempty"`
	UpdatedAt       time.Time  `json:"updatedAt"`
}
