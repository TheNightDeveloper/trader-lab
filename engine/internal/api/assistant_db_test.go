package api

import (
	"context"
	"encoding/json"
	"net/http"
	"sync/atomic"
	"testing"
	"time"

	"connectrpc.com/connect"
	"github.com/stretchr/testify/require"

	"tradinglab/engine/internal/assistant"
	labv1 "tradinglab/engine/internal/gen/lab/v1"
	"tradinglab/engine/internal/gen/lab/v1/labv1connect"
)

type assistantFunc func(context.Context, assistant.Request) (string, *assistant.Usage, error)

func (f assistantFunc) Explain(ctx context.Context, e assistant.Request) (string, *assistant.Usage, error) {
	return f(ctx, e)
}

func TestAssistantAuditsFailureAndReusesRecordedEvidence(t *testing.T) {
	ctx := context.Background()
	market, wall, _, id := paperFixture(t)
	usage := &assistant.Usage{InputTokens: 120, OutputTokens: 8}
	var calls atomic.Int32
	a := &Assistant{Store: market.Store, Clock: wall, DailyRequests: 1, Provider: assistantFunc(func(_ context.Context, prompt assistant.Request) (string, *assistant.Usage, error) {
		raw, err := prompt.InputJSON()
		require.NoError(t, err)
		var input assistant.Evidence
		require.NoError(t, json.Unmarshal(raw, &input))
		require.Equal(t, "rule entry", input.Match)
		require.EqualValues(t, 100*paperTestUnit, input.Close)
		if calls.Add(1) == 1 {
			return `{"focus":"rule","price":123}`, usage, nil
		}
		return `{"focus":"report"}`, usage, nil
	})}
	srv := serve(t, func(mux *http.ServeMux) { mux.Handle(labv1connect.NewAssistantServiceHandler(a)) })
	client := labv1connect.NewAssistantServiceClient(srv.Client(), srv.URL)
	explain := func(id int64) (*connect.Response[labv1.ExplainOpportunityResponse], error) {
		return client.ExplainOpportunity(ctx, connect.NewRequest(&labv1.ExplainOpportunityRequest{OpportunityId: id}))
	}
	_, err := explain(id + 1)
	require.Equal(t, connect.CodeNotFound, code(err))
	_, err = explain(id)
	require.Equal(t, connect.CodeUnavailable, code(err))
	_, err = explain(id)
	require.Equal(t, connect.CodeResourceExhausted, code(err))
	var status string
	var input int32
	var latency int64
	require.NoError(t, market.Store.Pool.QueryRow(ctx, `SELECT status, input_tokens, latency_ms FROM assistant_runs`).Scan(&status, &input, &latency))
	require.Equal(t, "invalid_output", status)
	require.Equal(t, usage.InputTokens, input)
	require.GreaterOrEqual(t, latency, int64(0))

	// Only the historical observation is used once the opportunity has expired.
	require.NoError(t, wall.Set(wall.Now().Add(24*time.Hour)))
	first, err := explain(id)
	require.NoError(t, err)
	require.False(t, first.Msg.GetCached())
	require.Equal(t, "paper-evidence", first.Msg.GetReportId())
	require.Equal(t, usdtP(100*paperTestUnit).GetUnits(), first.Msg.GetReferenceClose().GetUnits())
	require.Equal(t, labv1.ExplanationFocus_EXPLANATION_FOCUS_REPORT, first.Msg.GetFocus())
	second, err := explain(id)
	require.NoError(t, err)
	require.True(t, second.Msg.GetCached())
	require.Equal(t, first.Msg.GetFocus(), second.Msg.GetFocus())
	require.EqualValues(t, 2, calls.Load())
}

func TestAssistantDeduplicatesConcurrentRequestsAndPersistsCancellation(t *testing.T) {
	market, wall, _, id := paperFixture(t)
	started := make(chan struct{})
	a := &Assistant{Store: market.Store, Clock: wall, DailyRequests: 2, Provider: assistantFunc(func(ctx context.Context, _ assistant.Request) (string, *assistant.Usage, error) {
		close(started)
		<-ctx.Done()
		return "", nil, ctx.Err()
	})}
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	request := connect.NewRequest(&labv1.ExplainOpportunityRequest{OpportunityId: id})
	result := make(chan error, 1)
	go func() {
		_, err := a.ExplainOpportunity(ctx, request)
		result <- err
	}()
	select {
	case <-started:
	case err := <-result:
		t.Fatalf("provider did not start: %v", err)
	case <-ctx.Done():
		t.Fatal(ctx.Err())
	}
	_, err := a.ExplainOpportunity(ctx, connect.NewRequest(request.Msg))
	require.Equal(t, connect.CodeAborted, code(err))
	cancel()
	require.Equal(t, connect.CodeCanceled, code(<-result))
	var rows int
	var status string
	var usageMissing bool
	require.NoError(t, market.Store.Pool.QueryRow(context.Background(), `SELECT count(*), min(status), bool_and(input_tokens IS NULL) FROM assistant_runs`).Scan(&rows, &status, &usageMissing))
	require.Equal(t, 1, rows)
	require.Equal(t, "canceled", status)
	require.True(t, usageMissing)
}

func TestAssistantPaperPreviewUsesOnlyRecordedSignalRange(t *testing.T) {
	ctx := context.Background()
	market, wall, paperAPI, id := paperFixture(t)
	_, err := paperAPI.InitializePaperAccount(ctx, connect.NewRequest(&labv1.InitializePaperAccountRequest{
		Capital: usdtP(1000 * paperTestUnit), MaxLossPerTrade: usdtP(15 * paperTestUnit),
		MaxOpenLoss: usdtP(30 * paperTestUnit), MaxSpotExposure: usdtP(250 * paperTestUnit),
	}))
	require.NoError(t, err)
	input := &labv1.PreviewPaperPlanRequest{Account: paperAccountRef(), OpportunityId: id, UseSignalRange: true}
	preview := func() *labv1.PreviewPaperPlanResponse {
		t.Helper()
		res, err := paperAPI.PreviewPaperPlan(ctx, connect.NewRequest(input))
		require.NoError(t, err)
		return res.Msg
	}
	require.Equal(t, "signal_range", preview().GetRestriction().GetCode())
	input.Stop = usdtP(90 * paperTestUnit)
	_, err = paperAPI.PreviewPaperPlan(ctx, connect.NewRequest(input))
	require.Equal(t, connect.CodeInvalidArgument, code(err))
	input.Stop = nil

	record, err := market.Store.RecordedMarketOpportunity(ctx, id)
	require.NoError(t, err)
	bars, err := decodeOpportunitySnapshot(record)
	require.NoError(t, err)
	last := &bars[len(bars)-1]
	last.L.V, last.H.V = 90*paperTestUnit, 120*paperTestUnit
	snapshot, err := json.Marshal(bars)
	require.NoError(t, err)
	digest := paperPlanHash(snapshot)
	_, err = market.Store.Pool.Exec(ctx, `UPDATE market_opportunities SET snapshot = $2, snapshot_sha256 = $3 WHERE id = $1`, id, snapshot, digest)
	require.NoError(t, err)

	a := &Assistant{Store: market.Store, Clock: wall, DailyRequests: 1, Provider: assistantFunc(func(context.Context, assistant.Request) (string, *assistant.Usage, error) {
		return `{"focus":"rule"}`, &assistant.Usage{InputTokens: 100, OutputTokens: 8}, nil
	})}
	explained, err := a.ExplainOpportunity(ctx, connect.NewRequest(&labv1.ExplainOpportunityRequest{OpportunityId: id}))
	require.NoError(t, err)
	plan := preview().GetPlan()
	require.NotNil(t, plan)
	require.True(t, plan.GetUsesSignalRange())
	require.Equal(t, digest, plan.GetSnapshotSha256())
	require.Equal(t, explained.Msg.GetPaperStop().GetUnits(), plan.GetStop().GetUnits())
	require.Equal(t, explained.Msg.GetPaperTakeProfit().GetUnits(), plan.GetTakeProfit().GetUnits())
	require.NotEmpty(t, plan.GetEstimatedCost().GetUnits())
	book, err := paperAPI.GetPaperAccount(ctx, connect.NewRequest(&labv1.GetPaperAccountRequest{}))
	require.NoError(t, err)
	require.Empty(t, book.Msg.GetRecentReceipts())

	_, err = market.Store.Pool.Exec(ctx, `UPDATE market_opportunities SET snapshot_sha256 = 'corrupt' WHERE id = $1`, id)
	require.NoError(t, err)
	_, err = paperAPI.PreviewPaperPlan(ctx, connect.NewRequest(input))
	require.Equal(t, connect.CodeUnknown, code(err))
}
