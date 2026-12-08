package api

import (
	"context"
	"encoding/base64"
	"encoding/json"
	"io"
	"net/http"
	"strings"
	"sync"
	"testing"
	"time"

	"connectrpc.com/connect"
	"github.com/stretchr/testify/require"

	"tradinglab/engine/internal/eval"
	labv1 "tradinglab/engine/internal/gen/lab/v1"
	"tradinglab/engine/internal/metrics"
	"tradinglab/engine/internal/store/db"
)

type avalAITransport func(*http.Request) (*http.Response, error)

func (f avalAITransport) RoundTrip(req *http.Request) (*http.Response, error) { return f(req) }

func avalAIReply(status int, payload string) *http.Response {
	return &http.Response{StatusCode: status, Body: io.NopCloser(strings.NewReader(payload))}
}

func TestAvalAIAgentSettingsAndComparison(t *testing.T) {
	ctx := context.Background()
	market, wall, _, id := paperFixture(t)
	secret := base64.StdEncoding.EncodeToString(make([]byte, 32))
	encryption, err := AgentEncryption(secret)
	require.NoError(t, err)
	var mu sync.Mutex
	type inferenceRequest struct {
		Model    string `json:"model"`
		Limit    int    `json:"max_completion_tokens"`
		Messages []struct {
			Role, Content string
		} `json:"messages"`
	}
	var requests []inferenceRequest
	a := &Assistant{Store: market.Store, Clock: wall, KeyEncryption: encryption, ProviderHTTP: &http.Client{Transport: avalAITransport(func(r *http.Request) (*http.Response, error) {
		if r.URL.Host != "api.avalai.ir" {
			t.Error("credential left the fixed AvalAI host")
			return avalAIReply(http.StatusForbidden, ""), nil
		}
		if r.Header.Get("Authorization") != "Bearer fixture-key" {
			return avalAIReply(http.StatusUnauthorized, `{"error":"do not echo the key"}`), nil
		}
		switch r.URL.Path {
		case "/v1/models":
			return avalAIReply(200, `{"data":[{"id":"model-a","mode":"chat"},{"id":"model-b","mode":"chat"},{"id":"no-schema","mode":"chat"},{"id":"image","mode":"image_generation"}]}`), nil
		case "/v1/models/model-a", "/v1/models/model-b":
			return avalAIReply(200, `{"id":"`+strings.TrimPrefix(r.URL.Path, "/v1/models/")+`","extra":{"metadata":{"mode":"chat","supports_response_schema":true}}}`), nil
		case "/v1/models/no-schema":
			return avalAIReply(200, `{"id":"no-schema","extra":{"metadata":{"mode":"chat"}}}`), nil
		case "/v1/chat/completions":
			var call inferenceRequest
			if err := json.NewDecoder(r.Body).Decode(&call); err != nil {
				t.Error(err)
				return avalAIReply(http.StatusBadRequest, ""), nil
			}
			mu.Lock()
			requests = append(requests, call)
			mu.Unlock()
			finish := "stop"
			content := `{"findings":[{"text":"بازه اعتبار کوتاه است","refs":["validity"]}],"follow_up":{"text":"کندل را بررسی کنید","refs":["candle"]}}`
			if call.Model == "model-b" && call.Limit == 1024 {
				finish, content = "length", `{"findings":[`
			}
			body, _ := json.Marshal(map[string]any{
				"model": call.Model, "choices": []any{map[string]any{
					"finish_reason": finish, "message": map[string]string{"role": "assistant", "content": content},
				}}, "usage": map[string]int{"prompt_tokens": 150, "completion_tokens": 50},
			})
			return avalAIReply(200, string(body)), nil
		default:
			return avalAIReply(http.StatusNotFound, ""), nil
		}
	})}}
	setKey := func(key string) (*connect.Response[labv1.SetAvalAiKeyResponse], error) {
		return a.SetAvalAiKey(ctx, connect.NewRequest(&labv1.SetAvalAiKeyRequest{Change: &labv1.SetAvalAiKeyRequest_ApiKey{ApiKey: key}}))
	}
	saved, err := setKey("fixture-key")
	require.NoError(t, err)
	require.True(t, saved.Msg.Settings.KeyConfigured)
	require.False(t, saved.Msg.Settings.Enabled)
	require.Zero(t, saved.Msg.Settings.DailyRequests)
	raw, err := market.Store.GetSetting(ctx, agentSettingsKey)
	require.NoError(t, err)
	require.NotContains(t, string(raw), "fixture-key")
	_, err = setKey("bad-key")
	require.Equal(t, connect.CodePermissionDenied, code(err))
	after, err := market.Store.GetSetting(ctx, agentSettingsKey)
	require.NoError(t, err)
	require.Equal(t, raw, after, "a rejected replacement leaves the old key intact")
	restarted, err := AgentEncryption(secret)
	require.NoError(t, err)
	a.KeyEncryption = restarted
	catalog, err := a.ListAvalAiModels(ctx, connect.NewRequest(&labv1.ListAvalAiModelsRequest{}))
	require.NoError(t, err)
	require.Equal(t, []string{"model-a", "model-b", "no-schema"}, catalog.Msg.ModelIds)
	_, err = a.UpdateAiAgentSettings(ctx, connect.NewRequest(&labv1.UpdateAiAgentSettingsRequest{AllowedModels: []string{"no-schema"}}))
	require.Equal(t, connect.CodeInvalidArgument, code(err))
	_, err = a.UpdateAiAgentSettings(ctx, connect.NewRequest(&labv1.UpdateAiAgentSettingsRequest{
		Enabled: true, DefaultModel: "model-a", AllowedModels: []string{"model-a", "model-b"}, DailyRequests: 3,
	}))
	require.NoError(t, err)

	analyze := func(extended bool, models ...string) *labv1.AnalyzeOpportunityResponse {
		t.Helper()
		out, err := a.AnalyzeOpportunity(ctx, connect.NewRequest(&labv1.AnalyzeOpportunityRequest{
			OpportunityId: id, Models: &labv1.AnalysisModels{ModelIds: models, ExtendedOutput: extended},
		}))
		require.NoError(t, err)
		return out.Msg
	}
	require.Equal(t, labv1.AnalysisStatus_ANALYSIS_STATUS_UNAVAILABLE, analyze(true, "model-a").Analyses[0].Status)
	require.Empty(t, requests)
	comparison := analyze(false, "model-a", "model-b")
	require.NotEmpty(t, comparison.Evidence.Reason)
	require.NotEmpty(t, comparison.Open.Units)
	require.NotEmpty(t, comparison.High.Units)
	require.NotEmpty(t, comparison.Low.Units)
	require.Equal(t, labv1.AnalysisStatus_ANALYSIS_STATUS_SUCCEEDED, comparison.Analyses[0].Status)
	require.Equal(t, []string{"candle"}, comparison.Analyses[0].FollowUp.EvidenceRefs)
	require.Equal(t, labv1.AnalysisStatus_ANALYSIS_STATUS_OUTPUT_LIMIT, comparison.Analyses[1].Status)
	require.Empty(t, comparison.Analyses[1].Findings)
	require.Len(t, requests, 2)
	require.Equal(t, requests[0].Messages, requests[1].Messages, "models must receive identical input")
	require.Equal(t, "system", requests[0].Messages[0].Role)
	require.Equal(t, "user", requests[0].Messages[1].Role)
	require.Contains(t, requests[0].Messages[1].Content, `"ohlc"`)

	retry := analyze(true, "model-b")
	require.Equal(t, labv1.AnalysisStatus_ANALYSIS_STATUS_SUCCEEDED, retry.Analyses[0].Status)
	require.Equal(t, 2048, requests[2].Limit)
	cached := analyze(false, "model-b", "model-a")
	require.True(t, cached.Analyses[0].Cached)
	require.True(t, cached.Analyses[1].Cached)
	require.Len(t, requests, 3)

	insertReport := func(id string, from time.Time) {
		t.Helper()
		split, err := json.Marshal(eval.Split{OOS: eval.Window{From: from, To: wall.Now()}})
		require.NoError(t, err)
		evaluation, err := json.Marshal(eval.Evaluation{OOS: eval.RunView{Metrics: []metrics.Metric{
			{Key: "closed_trades", Unit: metrics.Count, V: 3, Valid: true},
		}}})
		require.NoError(t, err)
		require.NoError(t, market.Store.InsertReport(ctx, db.InsertReportParams{
			ID: id, Title: id, Spec: []byte(`{}`), Split: split, Evaluation: evaluation, Holdout: []byte(`{}`),
		}))
	}
	insertReport("first", wall.Now().Add(-48*time.Hour))
	insertReport("second", wall.Now().Add(-24*time.Hour))
	reportModels := &labv1.AnalysisModels{ModelIds: []string{"model-a", "model-b"}}
	mismatched, err := a.AnalyzeReports(ctx, connect.NewRequest(&labv1.AnalyzeReportsRequest{
		ReportIds: []string{"first", "second"}, Models: reportModels,
	}))
	require.NoError(t, err)
	require.Equal(t, "period", mismatched.Msg.BlockingAssumptions[0].Key)
	require.Empty(t, mismatched.Msg.Analyses)
	quota, err := a.AnalyzeReports(ctx, connect.NewRequest(&labv1.AnalyzeReportsRequest{
		ReportIds: []string{"first"}, Models: reportModels,
	}))
	require.NoError(t, err)
	require.Len(t, quota.Msg.Analyses, 2)
	for _, result := range quota.Msg.Analyses {
		require.Equal(t, labv1.AnalysisStatus_ANALYSIS_STATUS_QUOTA, result.Status)
	}
	require.Len(t, requests, 3)
	var count int
	require.NoError(t, market.Store.Pool.QueryRow(ctx, "SELECT count(*) FROM assistant_runs WHERE provider = 'avalai'").Scan(&count))
	require.Equal(t, 3, count)
	removed, err := a.SetAvalAiKey(ctx, connect.NewRequest(&labv1.SetAvalAiKeyRequest{Change: &labv1.SetAvalAiKeyRequest_Remove{Remove: true}}))
	require.NoError(t, err)
	require.False(t, removed.Msg.Settings.KeyConfigured)
	require.False(t, removed.Msg.Settings.Enabled)
	require.Empty(t, removed.Msg.Settings.AllowedModels)
}

func TestAvalAIReportEvidencePreservesMissingAndThinSamples(t *testing.T) {
	window := eval.Window{From: time.UnixMilli(1700000000000), To: time.UnixMilli(1700001000000)}
	base := &labv1.ReviewReportsResponse{References: []*labv1.ResearchReference{
		{ReportId: "private-id", Title: "private title", OosWindow: windowP(window)},
		{ReportId: "other-id", Title: "other title", OosWindow: windowP(window)},
	}}
	rows := []eval.Comparable{
		{Metrics: []metrics.Metric{
			{Key: "total_return", V: 123451, Valid: true, Unit: metrics.Ratio, Scale: 6},
			{Key: "closed_trades", V: 3, Valid: true, Unit: metrics.Count},
		}},
		{Metrics: []metrics.Metric{
			{Key: "max_drawdown", V: 56, Valid: true, Unit: metrics.Ratio, Scale: 6},
			{Key: "closed_trades", V: 100, Valid: true, Unit: metrics.Count},
		}},
	}
	evidence, prompt := reportAnalysisEvidence(base, rows, false)
	raw, err := prompt.InputJSON()
	require.NoError(t, err)
	require.JSONEq(t, `{"n":30,"rows":[{"m":["123451",null,"3"],"w":["1700000000000","1700001000000"],"s":true},{"m":[null,"56","100"],"w":["1700000000000","1700001000000"]}]}`, string(raw))
	require.True(t, evidence.Evidence[0].InsufficientSample)
	require.False(t, evidence.Evidence[0].Metrics[1].Valid)
	require.Equal(t, "56", evidence.Evidence[1].Metrics[1].Value.Units)
	_, err = prompt.Parse(`{"findings":[{"text":"افت گزارش اول","refs":["1d"]}],"follow_up":null}`)
	require.Error(t, err)
	_, err = prompt.Parse(`{"findings":[{"text":"نمونه و داده ناقص است","refs":["1s","1m"]}],"follow_up":{"text":"پنجره را بازبینی کنید","refs":["1w"]}}`)
	require.NoError(t, err)
}
