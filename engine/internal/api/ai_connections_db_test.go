package api

import (
	"context"
	"encoding/base64"
	"encoding/json"
	"net/http"
	"sync"
	"testing"

	"connectrpc.com/connect"
	"github.com/jackc/pgx/v5"
	"github.com/stretchr/testify/require"

	labv1 "tradinglab/engine/internal/gen/lab/v1"
	"tradinglab/engine/internal/store/db"
)

func TestAiConnectionsMigrateAndCompareIdenticalModelIDs(t *testing.T) {
	ctx := context.Background()
	market, clock, _, opportunityID := paperFixture(t)
	encryption, err := AgentEncryption(base64.StdEncoding.EncodeToString(make([]byte, 32)))
	require.NoError(t, err)
	var mu sync.Mutex
	bodies := map[string][]json.RawMessage{}
	a := &Assistant{
		Store: market.Store, Clock: clock, KeyEncryption: encryption,
		ProviderHTTP: &http.Client{Transport: avalAITransport(func(req *http.Request) (*http.Response, error) {
			key := req.Header.Get("Authorization")
			if key == "Bearer rejected" {
				return avalAIReply(http.StatusUnauthorized, ""), nil
			}
			if req.Method == http.MethodGet {
				if key == "Bearer manual" {
					return avalAIReply(http.StatusMethodNotAllowed, ""), nil
				}
				return avalAIReply(200, `{"data":[{"id":"shared"}]}`), nil
			}
			var body struct{ Messages json.RawMessage }
			if err := json.NewDecoder(req.Body).Decode(&body); err != nil {
				return nil, err
			}
			mu.Lock()
			bodies[key] = append(bodies[key], body.Messages)
			mu.Unlock()
			return avalAIReply(200, `{"choices":[{"finish_reason":"stop","message":{"role":"assistant","content":"{\"findings\":[{\"text\":\"کندل را بررسی کنید\",\"refs\":[\"candle\"]}],\"follow_up\":null}"}}]}`), nil
		})},
	}
	legacy := avalAISettings{Version: 4, Key: encryption.Seal(nil, nil, []byte("legacy"), []byte(avalAISettingsKey)),
		Enabled: true, DefaultModel: "shared", Models: []string{"shared"}, Daily: 1}
	raw, err := json.Marshal(legacy)
	require.NoError(t, err)
	require.NoError(t, market.Store.PutSetting(ctx, db.PutSettingParams{Key: avalAISettingsKey, Value: raw}))
	require.NoError(t, a.MigrateAgentSettings(ctx))
	require.NoError(t, a.MigrateAgentSettings(ctx))
	_, err = market.Store.GetSetting(ctx, avalAISettingsKey)
	require.ErrorIs(t, err, pgx.ErrNoRows)
	settings, err := a.GetAiAgentSettings(ctx, connect.NewRequest(&labv1.GetAiAgentSettingsRequest{}))
	require.NoError(t, err)
	require.Equal(t, "avalai", settings.Msg.Settings.DefaultSelection.ConnectionId)
	require.True(t, settings.Msg.Settings.Connections[0].KeyConfigured)

	save := func(c *labv1.AiConnection, key string) (*connect.Response[labv1.SaveAiConnectionResponse], error) {
		return a.SaveAiConnection(ctx, connect.NewRequest(&labv1.SaveAiConnectionRequest{Connection: c, ApiKey: key}))
	}
	created, err := save(&labv1.AiConnection{Name: "Independent", BaseUrl: "https://gateway.example/v1",
		Protocol: labv1.AiProtocol_AI_PROTOCOL_CHAT_COMPLETIONS, Enabled: true, DailyRequests: 12}, "manual")
	require.NoError(t, err)
	c := created.Msg.Settings.Connections[1]
	require.False(t, c.Enabled)
	require.Zero(t, c.DailyRequests)
	require.False(t, c.CatalogAvailable)
	catalog, err := a.ListAiConnectionModels(ctx, connect.NewRequest(&labv1.ListAiConnectionModelsRequest{ConnectionId: c.Id}))
	require.NoError(t, err)
	require.False(t, catalog.Msg.CatalogAvailable)
	c.Enabled, c.DailyRequests, c.Models = true, 1, []*labv1.AiConnectionModel{{Id: "shared"}}
	_, err = save(c, "")
	require.NoError(t, err)
	_, err = save(c, "rejected")
	require.Equal(t, connect.CodePermissionDenied, code(err))

	run := func() []*labv1.ModelAnalysis {
		t.Helper()
		out, err := a.AnalyzeOpportunity(ctx, connect.NewRequest(&labv1.AnalyzeOpportunityRequest{
			OpportunityId: opportunityID, Models: &labv1.AnalysisModels{SelectedModels: []*labv1.AiModelRef{
				{ConnectionId: "avalai", ModelId: "shared"}, {ConnectionId: c.Id, ModelId: "shared"},
			}},
		}))
		require.NoError(t, err)
		return out.Msg.Analyses
	}
	first := run()
	require.Len(t, first, 2)
	require.Equal(t, "AvalAI", first[0].ConnectionName)
	require.Equal(t, "Independent", first[1].ConnectionName)
	for _, response := range first {
		require.Equal(t, labv1.AnalysisStatus_ANALYSIS_STATUS_SUCCEEDED, response.Status)
		require.True(t, response.UsageUnknown)
		require.False(t, response.Cached)
	}
	require.Len(t, bodies["Bearer legacy"], 1)
	require.Len(t, bodies["Bearer manual"], 1)
	require.JSONEq(t, string(bodies["Bearer legacy"][0]), string(bodies["Bearer manual"][0]))
	for _, response := range run() {
		require.True(t, response.Cached)
		require.True(t, response.UsageUnknown)
	}
	var rows int
	require.NoError(t, market.Store.Pool.QueryRow(ctx, "SELECT count(DISTINCT provider) FROM assistant_runs WHERE model = 'shared'").Scan(&rows))
	require.Equal(t, 2, rows)
}
