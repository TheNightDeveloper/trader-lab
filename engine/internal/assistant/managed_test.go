package assistant

import (
	"context"
	"encoding/json"
	"io"
	"net/http"
	"strings"
	"testing"

	"github.com/stretchr/testify/require"
)

func TestManagedProviderProtocols(t *testing.T) {
	tests := []struct {
		protocol                                                     Protocol
		base, catalog, inference, auth, header, models, reply, limit string
	}{
		{Compatible, "https://gateway.example/api/v1", "/api/v1/models", "/api/v1/chat/completions",
			"Authorization", "Bearer fixture-key", `{"data":[{"id":"shared"}]}`,
			`{"choices":[{"finish_reason":"stop","message":{"role":"assistant","content":"{\"focus\":\"rule\"}"}}]}`,
			"max_tokens"},
		{Claude, "", "/v1/models", "/v1/messages", "x-api-key", "fixture-key",
			`{"data":[{"id":"shared"}]}`,
			`{"stop_reason":"end_turn","content":[{"type":"text","text":"{\"focus\":\"rule\"}"}],"usage":{"input_tokens":11,"output_tokens":5}}`,
			"max_tokens"},
		{Gemini, "", "/v1beta/models", "/v1beta/models/shared:generateContent", "x-goog-api-key", "fixture-key",
			`{"models":[{"name":"models/shared","supportedGenerationMethods":["generateContent"]}]}`,
			`{"candidates":[{"finishReason":"STOP","content":{"parts":[{"text":"{\"focus\":\"rule\"}"}]}}],"usageMetadata":{"promptTokenCount":11,"candidatesTokenCount":5}}`,
			"generationConfig"},
	}
	for _, tt := range tests {
		t.Run(string(tt.protocol), func(t *testing.T) {
			client := &http.Client{Transport: transportFunc(func(req *http.Request) (*http.Response, error) {
				require.Equal(t, tt.header, req.Header.Get(tt.auth))
				if tt.protocol == Claude {
					require.Equal(t, "2023-06-01", req.Header.Get("anthropic-version"))
				}
				if req.Method == http.MethodGet {
					require.Equal(t, tt.catalog, req.URL.Path)
					return managedFixture(200, tt.models), nil
				}
				require.Equal(t, tt.inference, req.URL.Path)
				var body map[string]json.RawMessage
				require.NoError(t, json.NewDecoder(req.Body).Decode(&body))
				require.NotEmpty(t, body[tt.limit])
				require.NotContains(t, body, "tools")
				switch tt.protocol {
				case Compatible:
					require.JSONEq(t, `{"type":"json_object"}`, string(body["response_format"]))
					require.Contains(t, string(body["messages"]), "Return only JSON")
				case Claude:
					require.Contains(t, string(body["output_config"]), "json_schema")
				case Gemini:
					require.Contains(t, string(body["generationConfig"]), "responseJsonSchema")
				}
				return managedFixture(200, tt.reply), nil
			})}
			compat := tt.protocol == Compatible
			p, err := NewManaged(tt.protocol, tt.base, "fixture-key", "shared", compat, compat, client)
			require.NoError(t, err)
			catalog, err := p.Models(context.Background())
			require.NoError(t, err)
			require.Equal(t, []string{"shared"}, catalog)
			raw, tokens, err := p.Explain(context.Background(), Opportunity(Evidence{}))
			require.NoError(t, err)
			require.JSONEq(t, `{"focus":"rule"}`, raw)
			if compat {
				require.Nil(t, tokens)
			} else {
				require.Equal(t, &Usage{InputTokens: 11, OutputTokens: 5}, tokens)
			}
		})
	}
}

func TestManagedEndpointRejectsPrivateDestinationsAndRedirects(t *testing.T) {
	for _, target := range []string{
		"http://gateway.example/v1", "https://localhost/v1", "https://127.0.0.1/v1",
		"https://[::ffff:127.0.0.1]/v1", "https://100.64.1.1/v1", "https://169.254.169.254",
		"https://user@gateway.example/v1", "https://gateway.example/v1?key=value",
		"https://gateway.example/v1/../admin", "https://gateway.example/v1%2Fadmin",
	} {
		_, err := ValidateBaseURL(target)
		require.ErrorIs(t, err, errEndpoint, target)
	}
	_, err := publicDial(context.Background(), "tcp", "127.0.0.1:8080")
	require.ErrorIs(t, err, errEndpoint)

	calls := 0
	p, err := NewManaged(Compatible, "https://gateway.example/v1", "fixture-key", "shared", false, false,
		&http.Client{Transport: transportFunc(func(r *http.Request) (*http.Response, error) {
			calls++
			res := managedFixture(http.StatusTemporaryRedirect, "")
			res.Header = http.Header{"Location": {"https://different.example"}}
			res.Request = r
			return res, nil
		})})
	require.NoError(t, err)
	_, _, err = p.Explain(context.Background(), Opportunity(Evidence{}))
	require.ErrorIs(t, err, CatalogError(307))
	require.Equal(t, 1, calls, "never forward a managed credential on redirects")
}

func managedFixture(status int, content string) *http.Response {
	return &http.Response{StatusCode: status, Body: io.NopCloser(strings.NewReader(content))}
}
