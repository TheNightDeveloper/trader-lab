package assistant

import (
	"context"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"net/url"
	"regexp"
	"slices"
)

const avalAIBase = "https://api.avalai.ir/v1"

var avalAIModelID = regexp.MustCompile(`^[a-zA-Z0-9][a-zA-Z0-9._:/-]{0,127}$`)

func ValidAvalAIModel(id string) bool { return avalAIModelID.MatchString(id) }

// AvalAI uses the same bounded Chat Completions exchange as the original provider.
type AvalAI struct{ *OpenAI }

func NewAvalAI(key, model string, client *http.Client) *AvalAI {
	chat := newChat(key, model, client)
	chat.avalAI = true
	return &AvalAI{chat}
}

type CatalogError int

func (e CatalogError) Error() string { return fmt.Sprintf("model catalog returned HTTP %d", e) }

func (p *AvalAI) Models(ctx context.Context) ([]string, error) {
	var response struct {
		Data []struct {
			ID   string `json:"id"`
			Mode string `json:"mode"`
		} `json:"data"`
	}
	if err := p.catalog(ctx, "/models", &response); err != nil {
		return nil, err
	}
	if response.Data == nil {
		return nil, ErrInvalidOutput
	}
	ids := make([]string, 0, len(response.Data))
	for _, model := range response.Data {
		if model.Mode == "chat" && ValidAvalAIModel(model.ID) {
			ids = append(ids, model.ID)
		}
	}
	slices.Sort(ids)
	return slices.Compact(ids), nil
}

func (p *AvalAI) SupportsSchema(ctx context.Context, id string) (bool, error) {
	var model struct {
		ID    string `json:"id"`
		Extra struct {
			Metadata struct {
				Mode   string `json:"mode"`
				Schema bool   `json:"supports_response_schema"`
			} `json:"metadata"`
		} `json:"extra"`
	}
	if !ValidAvalAIModel(id) {
		return false, nil
	}
	if err := p.catalog(ctx, "/models/"+url.PathEscape(id), &model); err != nil {
		return false, err
	}
	return model.ID == id && model.Extra.Metadata.Mode == "chat" && model.Extra.Metadata.Schema, nil
}

func (p *AvalAI) catalog(ctx context.Context, path string, out any) error {
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, avalAIBase+path, nil)
	if err != nil {
		return err
	}
	req.Header.Set("Authorization", "Bearer "+p.key)
	res, err := p.client.Do(req)
	if err != nil {
		return err
	}
	defer func() { _ = res.Body.Close() }()
	if res.StatusCode != http.StatusOK {
		return CatalogError(res.StatusCode)
	}
	const maxCatalog = 4 << 20
	payload, err := io.ReadAll(io.LimitReader(res.Body, maxCatalog+1))
	if err != nil {
		return err
	}
	if len(payload) > maxCatalog || json.Unmarshal(payload, out) != nil {
		return ErrInvalidOutput
	}
	return nil
}
