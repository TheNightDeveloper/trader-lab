package assistant

import (
	"encoding/json"
	"errors"
	"io"
	"slices"
	"strings"
	"unicode/utf8"
)

const analysisPointSchema = `{"type":"object","properties":{"text":{"type":"string"},"refs":{"type":"array","items":{"type":"string"}}},"required":["text","refs"],"additionalProperties":false}`
const analysisSchema = `{"type":"json_schema","json_schema":{"name":"analysis","strict":true,"schema":{"type":"object","properties":{"findings":{"type":"array","items":` + analysisPointSchema + `},"follow_up":{"anyOf":[` + analysisPointSchema + `,{"type":"null"}]}},"required":["findings","follow_up"],"additionalProperties":false}}}`

const analysisInstructions = `Write concise Persian research notes using only these facts. findings lists all material observations, including data gaps and uncertainty; follow_up is one useful next research check, or null if unsupported. Cite evidence codes in every point. Do not invent numbers, infer unseen report contents, recommend trades, or repeat the evidence table.`

type analysisSpec struct {
	maxOutput int32
	refs      []string
	focus     string // A valid focus for the existing audit row.
}

type AnalysisPoint struct {
	Text string   `json:"text"`
	Refs []string `json:"refs"`
}

type Analysis struct {
	Findings []AnalysisPoint `json:"findings"`
	FollowUp *AnalysisPoint  `json:"follow_up"`
}

// AnalysisRequest puts stable instructions before compact engine evidence.
func AnalysisRequest(kind, legend string, evidence any, refs []string, auditFocus string, extended bool) Request {
	maxOutput := int32(1024)
	if extended {
		maxOutput = 2048
	}
	return Request{version: kind + "-analysis-v1", prompt: analysisInstructions + "\n" + legend, input: evidence,
		analysis: &analysisSpec{maxOutput: maxOutput, refs: refs, focus: auditFocus}}
}

func (r Request) IsAnalysis() bool { return r.analysis != nil }

func (r Request) ExtendedOutput() bool { return r.analysis != nil && r.analysis.maxOutput == 2048 }

func (r Request) parseAnalysis(raw string) (Result, error) {
	decoder := json.NewDecoder(strings.NewReader(raw))
	decoder.DisallowUnknownFields()
	// RawMessage distinguishes a required null follow-up from a missing field.
	var value struct {
		Findings []AnalysisPoint `json:"findings"`
		FollowUp json.RawMessage `json:"follow_up"`
	}
	if decoder.Decode(&value) != nil || !errors.Is(decoder.Decode(new(any)), io.EOF) ||
		len(value.Findings) == 0 || len(value.Findings) > 10 || len(value.FollowUp) == 0 {
		return Result{}, ErrInvalidOutput
	}
	analysis := &Analysis{Findings: value.Findings}
	decoder = json.NewDecoder(strings.NewReader(string(value.FollowUp)))
	decoder.DisallowUnknownFields()
	if decoder.Decode(&analysis.FollowUp) != nil {
		return Result{}, ErrInvalidOutput
	}
	for _, point := range analysis.Findings {
		if !r.validPoint(point) {
			return Result{}, ErrInvalidOutput
		}
	}
	if analysis.FollowUp != nil && !r.validPoint(*analysis.FollowUp) {
		return Result{}, ErrInvalidOutput
	}
	return Result{Focus: r.analysis.focus, Analysis: analysis}, nil
}

func (r Request) validPoint(point AnalysisPoint) bool {
	if strings.TrimSpace(point.Text) == "" || !utf8.ValidString(point.Text) ||
		utf8.RuneCountInString(point.Text) > 600 || len(point.Refs) == 0 || len(point.Refs) > len(r.analysis.refs) {
		return false
	}
	for i, ref := range point.Refs {
		if !slices.Contains(r.analysis.refs, ref) || slices.Contains(point.Refs[:i], ref) {
			return false
		}
	}
	return true
}
