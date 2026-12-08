package api

import (
	"context"
	"crypto/cipher"
	"encoding/json"
	"errors"
	"fmt"
	"net/http"
	"time"

	"connectrpc.com/connect"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgtype"

	"tradinglab/engine/internal/assistant"
	"tradinglab/engine/internal/clock"
	labv1 "tradinglab/engine/internal/gen/lab/v1"
	"tradinglab/engine/internal/instrument"
	"tradinglab/engine/internal/store"
	"tradinglab/engine/internal/store/db"
)

const assistantTimeout = 12 * time.Second

type Assistant struct {
	Store         *store.Store
	Clock         clock.Clock
	Provider      assistant.Provider
	DailyRequests int
	KeyEncryption cipher.AEAD
	ProviderHTTP  *http.Client
}

type assistantSelection struct {
	assistant.Result
	model         string
	input, output int32
	cached        bool
	usageUnknown  bool
}

type assistantRoute struct {
	provider        assistant.Provider
	name, model     string
	connectionName  string
	daily           int
	settingsVersion uint64
	unavailable     error
}

func (a *Assistant) openAIRoute() assistantRoute {
	return assistantRoute{provider: a.Provider, name: "openai", model: assistant.Model, daily: a.DailyRequests}
}

func (a *Assistant) manualAssistant(ctx context.Context, model string, selected *labv1.AiModelRef) (assistantRoute, error) {
	s, err := readAgentSettings(ctx, a.Store.Queries)
	if err != nil {
		return assistantRoute{}, err
	}
	if !s.Enabled {
		if model != "" || selected != nil {
			return assistantRoute{}, invalid("انتخاب مدل به AI Agent فعال نیاز دارد")
		}
		return a.openAIRoute(), nil
	}
	ref := s.Default
	if selected != nil {
		ref = modelRef(selected)
	} else if model != "" {
		ref = agentModelRef{legacyAvalAI, model}
	}
	if ref == (agentModelRef{}) {
		return assistantRoute{}, connect.NewError(connect.CodeFailedPrecondition, errors.New("مدل پیش‌فرض را در AI Agent انتخاب کنید"))
	}
	return a.managedRoute(s, ref)
}

func (a *Assistant) managedRoute(s agentSettings, ref agentModelRef) (assistantRoute, error) {
	if !s.selectable(ref) {
		return assistantRoute{}, invalid("مدل انتخاب‌شده مجاز نیست")
	}
	c := s.Connections[s.connection(ref.Connection)]
	m := c.Models[c.model(ref.Model)]
	route := assistantRoute{name: c.ID, model: m.ID, connectionName: c.Name, daily: int(c.Daily), settingsVersion: s.Version}
	key, err := a.agentKey(c)
	if err == nil {
		route.provider, err = assistant.NewManaged(c.Protocol, c.Base, key, m.ID, m.JSONMode, m.LegacyLimit, a.ProviderHTTP)
	}
	route.unavailable = err
	return route, nil
}

func (a *Assistant) ExplainOpportunity(ctx context.Context, req *connect.Request[labv1.ExplainOpportunityRequest]) (*connect.Response[labv1.ExplainOpportunityResponse], error) {
	if req.Msg.GetOpportunityId() <= 0 {
		return nil, invalid("شناسهٔ فرصت معتبر نیست")
	}
	route, err := a.manualAssistant(ctx, req.Msg.GetModelId(), req.Msg.SelectedModel)
	if err != nil {
		return nil, err
	}
	if route.unavailable != nil {
		return nil, route.unavailable
	}
	if route.provider == nil || (route.name == "openai" && route.daily <= 0) {
		return nil, connect.NewError(connect.CodeFailedPrecondition, errors.New("دستیار در موتور فعال نشده است"))
	}
	input, err := a.opportunityEvidence(ctx, req.Msg.GetOpportunityId())
	if err != nil {
		return nil, err
	}
	selection, err := a.infer(ctx, route, input.reservation, assistant.Opportunity(input.candle))
	if err != nil {
		return nil, err
	}
	response := input.response
	response.Focus = explanationFocus[selection.Focus]
	response.Model, response.InputTokens, response.OutputTokens, response.Cached = selection.model, selection.input, selection.output, selection.cached
	return connect.NewResponse(response), nil
}

type opportunityAnalysisInput struct {
	response    *labv1.ExplainOpportunityResponse
	candle      assistant.Evidence
	validityMs  int64
	reservation db.ReserveAssistantRunParams
}

func (a *Assistant) opportunityEvidence(ctx context.Context, id int64) (*opportunityAnalysisInput, error) {
	if id <= 0 {
		return nil, invalid("شناسهٔ فرصت معتبر نیست")
	}
	record, err := a.Store.RecordedMarketOpportunity(ctx, id)
	if errors.Is(err, pgx.ErrNoRows) {
		return nil, connect.NewError(connect.CodeNotFound, errors.New("فرصت ثبت‌شده پیدا نشد"))
	}
	if err != nil {
		return nil, err
	}
	if record.ObservedAt.After(a.Clock.Now()) || instrument.ResearchError(record.Symbol) != nil {
		return nil, connect.NewError(connect.CodeFailedPrecondition, errors.New("شواهد این فرصت در دسترس نیست"))
	}
	bars, err := decodeOpportunitySnapshot(record)
	if err != nil {
		return nil, err
	}
	var match string
	switch record.Reason {
	case "rule entry", "rule regime entry: A", "rule regime entry: B":
		match = record.Reason
	default:
		return nil, connect.NewError(connect.CodeFailedPrecondition, errors.New("دلیل ثبت‌شده برای توضیح دستیار پشتیبانی نمی‌شود"))
	}
	last := bars[len(bars)-1]
	evidence := assistant.Evidence{Symbol: record.Symbol, Match: match, Open: last.O.V, High: last.H.V,
		Low: last.L.V, Close: last.C.V, ValidityMinutes: int64(record.ExpiresAt.Sub(record.ObservedAt) / time.Minute)}
	response := &labv1.ExplainOpportunityResponse{
		RuleVersionId: record.RuleVersionID, ReportId: record.ReportID, Reason: record.Reason,
		ReferenceClose: usdtP(record.ReferenceClose), CandleClosedAtUnixMs: ms(record.CandleClosedAt), ExpiresAtUnixMs: ms(record.ExpiresAt),
	}
	stop, target, ok := paperSignalRange(record, last)
	if ok {
		response.PaperStop, response.PaperTakeProfit = usdtP(stop), usdtP(target)
	}
	return &opportunityAnalysisInput{response: response, candle: evidence, validityMs: record.ExpiresAt.Sub(record.ObservedAt).Milliseconds(),
		reservation: db.ReserveAssistantRunParams{OpportunityID: record.ID, EvidenceSha256: record.SnapshotSha256}}, nil
}

// Shadow calls this pinned route regardless of the interactive agent settings.
func (a *Assistant) explain(ctx context.Context, reservation db.ReserveAssistantRunParams, request assistant.Request) (assistantSelection, error) {
	return a.infer(ctx, a.openAIRoute(), reservation, request)
}

func (a *Assistant) infer(ctx context.Context, route assistantRoute, reservation db.ReserveAssistantRunParams, request assistant.Request) (assistantSelection, error) {
	if route.unavailable != nil {
		return assistantSelection{usageUnknown: true}, route.unavailable
	}
	if route.provider == nil || (route.name == "openai" && route.daily <= 0) {
		return assistantSelection{}, connect.NewError(connect.CodeFailedPrecondition, errors.New("دستیار در موتور فعال نشده است"))
	}
	reservation.Model, reservation.Provider = route.model, route.name
	reservation.PromptVersion = request.Version()
	key := db.ReusableAssistantRunParams{OpportunityID: reservation.OpportunityID, EvidenceSha256: reservation.EvidenceSha256,
		Model: reservation.Model, PromptVersion: reservation.PromptVersion, Provider: route.name}
	var run db.AssistantRun
	var newID int64
	err := a.Store.InTx(ctx, func(q *db.Queries) error {
		if err := q.LockAssistantBudget(ctx); err != nil {
			return err
		}
		if route.name != "openai" {
			settings, err := readAgentSettings(ctx, q)
			if err != nil {
				return err
			}
			if settings.Version != route.settingsVersion {
				return connect.NewError(connect.CodeAborted, errors.New("تنظیمات دستیار تغییر کرده است"))
			}
		}
		now := a.Clock.Now()
		if reservation.ShadowHourID != 0 {
			// A stop or an expired cutoff can close the claim before paid admission.
			if _, err := q.LockShadowGate(ctx, db.LockShadowGateParams{ID: reservation.ShadowHourID, AsOf: now}); err != nil {
				return err
			}
		}
		// A dead worker cannot keep the same observation locked after its deadline.
		if err := q.InterruptAssistantRuns(ctx, now.Add(-time.Minute)); err != nil {
			return err
		}
		var err error
		run, err = q.ReusableAssistantRun(ctx, key)
		if !errors.Is(err, pgx.ErrNoRows) {
			return err
		}
		if request.ExtendedOutput() {
			limited, err := q.HasLimitedAssistantRun(ctx, db.HasLimitedAssistantRunParams(key))
			if err != nil {
				return err
			}
			if !limited {
				return connect.NewError(connect.CodeFailedPrecondition, errors.New("درخواست قبلی به سقف خروجی نرسیده است"))
			}
		}
		day := now.UTC().Truncate(24 * time.Hour)
		count, err := q.CountProviderAssistantRuns(ctx, db.CountProviderAssistantRunsParams{DayStart: day, DayEnd: day.Add(24 * time.Hour), Provider: route.name})
		if err != nil || count >= int64(route.daily) {
			return err
		}
		reservation.StartedAt = now
		newID, err = q.ReserveAssistantRun(ctx, reservation)
		return err
	})
	if err != nil {
		return assistantSelection{}, fmt.Errorf("reserve assistant run: %w", err)
	}
	switch {
	case run.Status == "succeeded":
		result := assistant.Result{Focus: run.Focus}
		if request.IsAnalysis() {
			result, err = request.Parse(run.AnalysisJson)
			if err != nil {
				return assistantSelection{}, err
			}
		}
		return assistantSelection{Result: result, model: route.model, input: run.InputTokens.Int32, output: run.OutputTokens.Int32,
			cached: true, usageUnknown: !run.InputTokens.Valid || !run.OutputTokens.Valid}, nil
	case run.Status == "running":
		return assistantSelection{}, connect.NewError(connect.CodeAborted, errors.New("توضیح همین شواهد در حال دریافت است"))
	case newID == 0:
		return assistantSelection{}, connect.NewError(connect.CodeResourceExhausted, errors.New("سهمیهٔ روزانهٔ دستیار تمام شده است"))
	}
	return a.run(ctx, route, newID, request)
}

func (a *Assistant) run(ctx context.Context, route assistantRoute, id int64, request assistant.Request) (assistantSelection, error) {
	timeout := assistantTimeout
	if request.IsDraft() || request.IsAnalysis() {
		// Generating a grounded explanation or rule tree can take longer than selecting a focus.
		timeout = 25 * time.Second
	}
	providerCtx, stop := context.WithTimeout(ctx, timeout)
	started := time.Now()
	raw, usage, err := route.provider.Explain(providerCtx, request)
	elapsed := time.Since(started).Milliseconds()
	if providerCtx.Err() != nil {
		err = providerCtx.Err()
	}
	stop()
	if errors.Is(err, assistant.ErrOutputLimit) && !request.IsAnalysis() {
		err = assistant.ErrInvalidOutput
	}
	var result assistant.Result
	if err == nil {
		result, err = request.Parse(raw)
		if route.name == "openai" && (usage == nil || usage.InputTokens <= 0 || usage.OutputTokens <= 0 || usage.OutputTokens > request.MaxOutput()) {
			err = assistant.ErrInvalidOutput
		}
	}
	status, code := assistantOutcome(err)
	finished := db.FinishAssistantRunParams{ID: id, Status: status, LatencyMs: &elapsed}
	if err == nil {
		finished.Focus = result.Focus
		if result.Analysis != nil {
			// Persist the typed result without the raw provider payload.
			encoded, _ := json.Marshal(result.Analysis)
			finished.AnalysisJson = string(encoded)
		}
	}
	if usage != nil {
		finished.InputTokens = pgtype.Int4{Int32: usage.InputTokens, Valid: usage.InputTokens >= 0}
		finished.OutputTokens = pgtype.Int4{Int32: usage.OutputTokens, Valid: usage.OutputTokens >= 0}
	}
	// Persist the result even when closing the UI has canceled the paid call.
	auditCtx, cancel := context.WithTimeout(context.WithoutCancel(ctx), 3*time.Second)
	defer cancel()
	updated, updateErr := a.Store.FinishAssistantRun(auditCtx, finished)
	if updateErr != nil {
		return assistantSelection{}, fmt.Errorf("finish assistant run: %w", updateErr)
	}
	if updated != 1 {
		return assistantSelection{}, connect.NewError(connect.CodeAborted, errors.New("درخواست توضیح منقضی شده است"))
	}
	selection := assistantSelection{Result: result, model: route.model, input: finished.InputTokens.Int32, output: finished.OutputTokens.Int32,
		usageUnknown: !finished.InputTokens.Valid || !finished.OutputTokens.Valid}
	if errors.Is(err, assistant.ErrOutputLimit) && request.IsAnalysis() {
		return selection, connect.NewError(code, assistant.ErrOutputLimit)
	}
	if err != nil {
		// Provider payloads and credentials never become client errors or journal entries.
		return selection, connect.NewError(code, errors.New("توضیح دستیار در دسترس نیست"))
	}
	return selection, nil
}

func assistantOutcome(err error) (string, connect.Code) {
	switch {
	case err == nil:
		return "succeeded", 0
	case errors.Is(err, context.Canceled):
		return "canceled", connect.CodeCanceled
	case errors.Is(err, context.DeadlineExceeded):
		return "timed_out", connect.CodeDeadlineExceeded
	case errors.Is(err, assistant.ErrOutputLimit):
		return "output_limit", connect.CodeUnavailable
	case errors.Is(err, assistant.ErrInvalidOutput):
		return "invalid_output", connect.CodeUnavailable
	default:
		return "provider_error", connect.CodeUnavailable
	}
}

var explanationFocus = map[string]labv1.ExplanationFocus{
	"rule": labv1.ExplanationFocus_EXPLANATION_FOCUS_RULE, "snapshot": labv1.ExplanationFocus_EXPLANATION_FOCUS_SNAPSHOT,
	"report": labv1.ExplanationFocus_EXPLANATION_FOCUS_REPORT,
}
