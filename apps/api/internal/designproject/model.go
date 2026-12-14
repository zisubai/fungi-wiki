package designproject

import "time"

type Project struct {
	ID                 string    `json:"id"`
	Name               string    `json:"name"`
	TargetType         string    `json:"targetType"`
	TargetValue        string    `json:"targetValue"`
	Objective          string    `json:"objective"`
	ChassisSpeciesID   string    `json:"chassisSpeciesId,omitempty"`
	ChassisLatinName   string    `json:"chassisLatinName,omitempty"`
	ChassisChineseName string    `json:"chassisChineseName,omitempty"`
	Status             string    `json:"status"`
	RiskLevel          string    `json:"riskLevel"`
	RiskSummary        string    `json:"riskSummary"`
	Notes              string    `json:"notes"`
	CreatedAt          time.Time `json:"createdAt"`
	UpdatedAt          time.Time `json:"updatedAt"`
}

type Input struct {
	Name             string `json:"name" binding:"required,max=200"`
	TargetType       string `json:"targetType" binding:"required,oneof=function product reading"`
	TargetValue      string `json:"targetValue" binding:"required_unless=TargetType reading,max=255"`
	Objective        string `json:"objective"`
	ChassisSpeciesID string `json:"chassisSpeciesId"`
	Notes            string `json:"notes"`
}
