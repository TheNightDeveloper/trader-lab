package api

import (
	"context"
	"crypto/sha256"
	"encoding/json"
	"errors"
	"fmt"
	"strconv"
	"sync"

	"connectrpc.com/connect"

	"tradinglab/engine/internal/assistant"
	"tradinglab/engine/internal/eval"
	labv1 "tradinglab/engine/internal/gen/lab/v1"
	"tradinglab/engine/internal/store/db"
)

func (a *Assistant) AnalyzeReports(ctx context.Context, req *connect.Request[labv1.AnalyzeReportsRequest]) (*connect.Response[labv1.AnalyzeReportsResponse], error) {
	routes, err := a.analysisRoutes(ctx, req.Msg.Models)
	if err != nil {
		return nil, err
	}
	base, comparables, err := a.reportEvidence(ctx, req.Msg.ReportIds)
	if err != nil {
		return nil, err
	}
	response, prompt := reportAnalysisEvidence(base, comparables, req.Msg.Models.GetExtendedOutput())
	if len(response.BlockingAssumptions) != 0 {
		return connect.NewResponse(response), nil
	}
	if !prompt.IsAnalysis() {
		// The deterministic evidence table still explains why no model was called.
		return connect.NewResponse(response), nil
	}
	digest, err := analysisDigest(prompt, req.Msg.ReportIds)
	if err != nil {
		return nil, err
	}
	reservation := db.ReserveAssistantRunParams{ReportIds: req.Msg.ReportIds, EvidenceSha256: digest}
	response.Analyses = a.compareModels(ctx, routes, reservation, prompt)
	return connect.NewResponse(response), nil
}

// Keep report ordinals and exact fixed-point values. Nulls and the sample
// flag let the model distinguish unknown measurements from poor results.
type compactResearchRow struct {
	Metrics [3]*string `json:"m"`
	Window  [2]string  `json:"w"`
	Thin    bool       `json:"s,omitempty"`
}

func reportAnalysisEvidence(base *labv1.ReviewReportsResponse, columns []eval.Comparable, extended bool) (*labv1.AnalyzeReportsResponse, assistant.Request) {
	response := &labv1.AnalyzeReportsResponse{BlockingAssumptions: base.BlockingAssumptions, MinimumClosedTrades: base.MinimumClosedTrades}
	rows := make([]compactResearchRow, len(columns))
	var refs []string
	var focus string
	for i, column := range columns {
		ordinal := strconv.Itoa(i + 1)
		report := base.References[i]
		row := &rows[i]
		row.Window = [2]string{
			strconv.FormatInt(report.OosWindow.GetFromUnixMs(), 10),
			strconv.FormatInt(report.OosWindow.GetToUnixMs(), 10),
		}
		entry := &labv1.ReportAnalysisEvidence{Report: report}
		var missing bool
		for j, candidate := range researchMetrics {
			metric, valid := reportMetric(column, j)
			display := &labv1.Metric{Key: candidate.key, Unit: string(candidate.unit)}
			if valid {
				display = metricP(metric)
				raw := strconv.FormatInt(metric.V, 10)
				row.Metrics[j] = &raw
				refs = append(refs, ordinal+string("rdn"[j]))
				focus = candidate.key
			} else {
				missing = true
			}
			entry.Metrics = append(entry.Metrics, display)
		}
		trades, valid := reportMetric(column, 2)
		row.Thin = !valid || trades.V < eval.MinReliableTrades
		entry.InsufficientSample = row.Thin
		refs = append(refs, ordinal+"w")
		if row.Thin {
			refs = append(refs, ordinal+"s")
		}
		if missing {
			refs = append(refs, ordinal+"m")
		}
		response.Evidence = append(response.Evidence, entry)
	}
	if focus == "" {
		return response, assistant.Request{}
	}
	input := struct {
		MinTrades int                  `json:"n"`
		Rows      []compactResearchRow `json:"rows"`
	}{eval.MinReliableTrades, rows}
	const legend = "rows are ordered 1-based. m=[return ppm, drawdown ppm, closed trades]; null=missing. w=[OOS from,exclusive to] UTC ms. s=insufficient sample, n=minimum trades. Cite row number + r=return,d=drawdown,n=trades,w=window,s=thin sample,m=missing (e.g. 1r)."
	return response, assistant.AnalysisRequest("reports", legend, input, refs, focus, extended)
}

func (a *Assistant) AnalyzeOpportunity(ctx context.Context, req *connect.Request[labv1.AnalyzeOpportunityRequest]) (*connect.Response[labv1.AnalyzeOpportunityResponse], error) {
	routes, err := a.analysisRoutes(ctx, req.Msg.Models)
	if err != nil {
		return nil, err
	}
	evidence, err := a.opportunityEvidence(ctx, req.Msg.GetOpportunityId())
	if err != nil {
		return nil, err
	}
	candle, base := evidence.candle, evidence.response
	refs := []string{"rule", "candle", "validity"}
	hasReport := base.ReportId != ""
	if hasReport {
		refs = append(refs, "report")
	}
	input := struct {
		Symbol     string    `json:"s"`
		Trigger    string    `json:"t"`
		Prices     [4]string `json:"ohlc"`
		ValidityMs int64     `json:"v"`
		HasReport  bool      `json:"r"`
	}{candle.Symbol, candle.Match, [4]string{
		strconv.FormatInt(candle.Open, 10), strconv.FormatInt(candle.High, 10),
		strconv.FormatInt(candle.Low, 10), strconv.FormatInt(candle.Close, 10),
	}, evidence.validityMs, hasReport}
	const legend = "s=symbol; t=verified trigger (ref rule); ohlc=open/high/low/close at one fixed scale (ref candle); v=validity in ms (ref validity); r=linked report exists, its contents are unknown (ref report only if true)."
	prompt := assistant.AnalysisRequest("opportunity", legend, input, refs, "snapshot", req.Msg.Models.GetExtendedOutput())
	digest, err := analysisDigest(prompt, []string{evidence.reservation.EvidenceSha256})
	if err != nil {
		return nil, err
	}
	evidence.reservation.EvidenceSha256 = digest
	analyses := a.compareModels(ctx, routes, evidence.reservation, prompt)
	return connect.NewResponse(&labv1.AnalyzeOpportunityResponse{
		Evidence: base, Open: usdtP(candle.Open), High: usdtP(candle.High), Low: usdtP(candle.Low), Symbol: candle.Symbol, Analyses: analyses,
	}), nil
}

func analysisDigest(prompt assistant.Request, sources []string) (string, error) {
	input, err := prompt.InputJSON()
	if err != nil {
		return "", err
	}
	// Local source IDs keep visually identical evidence tied to the correct report links.
	local, _ := json.Marshal(sources)
	return fmt.Sprintf("%x", sha256.Sum256(append(append(local, '\n'), input...))), nil
}

func (a *Assistant) analysisRoutes(ctx context.Context, models *labv1.AnalysisModels) ([]assistantRoute, error) {
	refs := models.GetSelectedModels()
	if len(refs) > 0 && len(models.GetModelIds()) > 0 {
		return nil, invalid("فقط یک قالب انتخاب مدل ارسال کنید")
	}
	for _, id := range models.GetModelIds() {
		refs = append(refs, &labv1.AiModelRef{ConnectionId: legacyAvalAI, ModelId: id})
	}
	if len(refs) == 0 || len(refs) > 3 || (models.GetExtendedOutput() && len(refs) != 1) {
		return nil, invalid("یک تا سه مدل یکتا انتخاب کنید")
	}
	s, err := readAgentSettings(ctx, a.Store.Queries)
	if err != nil {
		return nil, err
	}
	if !s.Enabled {
		return nil, connect.NewError(connect.CodeFailedPrecondition, errors.New("AI Agent فعال نیست"))
	}
	routes := make([]assistantRoute, 0, len(refs))
	seen := make(map[agentModelRef]bool, len(refs))
	for _, model := range refs {
		ref := modelRef(model)
		if seen[ref] {
			return nil, invalid("مدل تکراری انتخاب شده است")
		}
		seen[ref] = true
		route, err := a.managedRoute(s, ref)
		if err != nil {
			return nil, err
		}
		routes = append(routes, route)
	}
	return routes, nil
}

func (a *Assistant) compareModels(ctx context.Context, routes []assistantRoute, reservation db.ReserveAssistantRunParams, prompt assistant.Request) []*labv1.ModelAnalysis {
	results := make([]*labv1.ModelAnalysis, len(routes))
	var group sync.WaitGroup
	for i, route := range routes {
		// Admission still passes through the shared transactional budget lock.
		group.Go(func() {
			selection, err := a.infer(ctx, route, reservation, prompt)
			result := &labv1.ModelAnalysis{
				ModelId: route.model, Selection: modelRefP(agentModelRef{route.name, route.model}), ConnectionName: route.connectionName,
				InputTokens: selection.input, OutputTokens: selection.output, Cached: selection.cached,
				UsageUnknown: selection.usageUnknown || (selection.input == 0 && selection.output == 0),
			}
			switch {
			case err == nil:
				result.Status = labv1.AnalysisStatus_ANALYSIS_STATUS_SUCCEEDED
				for _, point := range selection.Analysis.Findings {
					result.Findings = append(result.Findings, analysisPointP(point))
				}
				if point := selection.Analysis.FollowUp; point != nil {
					result.FollowUp = analysisPointP(*point)
				}
			case errors.Is(err, assistant.ErrOutputLimit):
				result.Status = labv1.AnalysisStatus_ANALYSIS_STATUS_OUTPUT_LIMIT
			case connect.CodeOf(err) == connect.CodeResourceExhausted:
				result.Status = labv1.AnalysisStatus_ANALYSIS_STATUS_QUOTA
			case connect.CodeOf(err) == connect.CodeAborted:
				result.Status = labv1.AnalysisStatus_ANALYSIS_STATUS_IN_PROGRESS
			default:
				result.Status = labv1.AnalysisStatus_ANALYSIS_STATUS_UNAVAILABLE
			}
			results[i] = result
		})
	}
	group.Wait()
	return results
}

func analysisPointP(point assistant.AnalysisPoint) *labv1.AnalysisPoint {
	return &labv1.AnalysisPoint{Text: point.Text, EvidenceRefs: point.Refs}
}
