package assistant

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"net/url"
	"slices"
	"strings"
)

type Protocol string

const (
	Compatible Protocol = "chat_completions"
	Claude     Protocol = "claude"
	Gemini     Protocol = "gemini"
	AvalAIBase          = "https://api.avalai.ir/v1"
)

func ProviderBase(protocol Protocol, base string) (string, error) {
	switch protocol {
	case Compatible:
		return ValidateBaseURL(base)
	case Claude:
		return "https://api.anthropic.com/v1", nil
	case Gemini:
		return "https://generativelanguage.googleapis.com/v1beta", nil
	default:
		return "", errEndpoint
	}
}

var ErrNoCatalog = errors.New("provider does not expose a model catalog")

type Managed struct {
	protocol              Protocol
	base, key, model      string
	jsonMode, legacyLimit bool
	client                *http.Client
}

func NewManaged(protocol Protocol, base, key, model string, jsonMode, legacyLimit bool, fixture *http.Client) (*Managed, error) {
	base, err := ProviderBase(protocol, base)
	if err != nil {
		return nil, err
	}
	if model != "" && (!ValidAvalAIModel(model) || (protocol == Gemini && strings.ContainsAny(model, ":/"))) {
		return nil, ErrInvalidOutput
	}
	return &Managed{protocol: protocol, base: base, key: key, model: model,
		jsonMode: jsonMode, legacyLimit: legacyLimit, client: managedHTTP(fixture)}, nil
}

func (p *Managed) headers(req *http.Request) {
	switch p.protocol {
	case Claude:
		req.Header.Set("x-api-key", p.key)
		req.Header.Set("anthropic-version", "2023-06-01")
	case Gemini:
		req.Header.Set("x-goog-api-key", p.key)
	default:
		req.Header.Set("Authorization", "Bearer "+p.key)
	}
}

func (p *Managed) decode(req *http.Request, limit int64, response any) error {
	p.headers(req)
	res, err := p.client.Do(req)
	if err != nil {
		return err
	}
	defer func() { _ = res.Body.Close() }()
	if res.StatusCode != http.StatusOK {
		return CatalogError(res.StatusCode)
	}
	raw, err := io.ReadAll(io.LimitReader(res.Body, limit+1))
	if err != nil {
		return err
	}
	if int64(len(raw)) > limit || json.Unmarshal(raw, response) != nil {
		return ErrInvalidOutput
	}
	return nil
}

func (p *Managed) Models(ctx context.Context) ([]string, error) {
	var ids []string
	var next string
	for page := 0; page < 16; page++ {
		target := p.base + "/models"
		if next != "" {
			key := "after_id"
			if p.protocol == Gemini {
				key = "pageToken"
			}
			target += "?" + url.Values{key: []string{next}}.Encode()
		}
		req, err := http.NewRequestWithContext(ctx, http.MethodGet, target, nil)
		if err != nil {
			return nil, err
		}
		var result struct {
			Data   []struct{ ID, Mode string } `json:"data"`
			Models []struct {
				Name    string   `json:"name"`
				Methods []string `json:"supportedGenerationMethods"`
			} `json:"models"`
			HasMore   bool   `json:"has_more"`
			LastID    string `json:"last_id"`
			PageToken string `json:"nextPageToken"`
		}
		if err := p.decode(req, 4<<20, &result); err != nil {
			var status CatalogError
			if p.protocol == Compatible && errors.As(err, &status) &&
				(status == http.StatusNotFound || status == http.StatusMethodNotAllowed || status == http.StatusNotImplemented) {
				return nil, ErrNoCatalog
			}
			return nil, err
		}
		prior := next
		next = ""
		if p.protocol == Gemini {
			for _, model := range result.Models {
				if slices.Contains(model.Methods, "generateContent") {
					ids = append(ids, strings.TrimPrefix(model.Name, "models/"))
				}
			}
			next = result.PageToken
		} else {
			if p.protocol == Compatible && result.Data == nil {
				return nil, ErrNoCatalog
			}
			for _, model := range result.Data {
				if model.Mode == "" || model.Mode == "chat" {
					ids = append(ids, model.ID)
				}
			}
			if p.protocol == Claude && result.HasMore {
				next = result.LastID
			}
		}
		if next == "" {
			ids = slices.DeleteFunc(ids, func(id string) bool { return !ValidAvalAIModel(id) })
			slices.Sort(ids)
			return slices.Compact(ids), nil
		}
		if prior == next {
			break
		}
	}
	return nil, ErrInvalidOutput
}

func (p *Managed) inferenceURL() string {
	switch p.protocol {
	case Claude:
		return p.base + "/messages"
	case Gemini:
		return p.base + "/models/" + url.PathEscape(p.model) + ":generateContent"
	default:
		return p.base + "/chat/completions"
	}
}

func (p *Managed) Explain(ctx context.Context, request Request) (string, *Usage, error) {
	if p.model == "" {
		return "", nil, ErrInvalidOutput
	}
	payload, err := p.payload(request)
	if err != nil {
		return "", nil, err
	}
	req, err := http.NewRequestWithContext(ctx, http.MethodPost, p.inferenceURL(), bytes.NewReader(payload))
	if err != nil {
		return "", nil, err
	}
	req.Header.Set("Content-Type", "application/json")
	var result managedResult
	if err := p.decode(req, 128<<10, &result); err != nil {
		return "", nil, err
	}
	return result.normalize(p.protocol)
}

func (p *Managed) payload(request Request) ([]byte, error) {
	input, err := request.InputJSON()
	if err != nil {
		return nil, err
	}
	var format struct {
		Schema struct {
			Body json.RawMessage `json:"schema"`
		} `json:"json_schema"`
	}
	if json.Unmarshal(request.schema(), &format) != nil {
		return nil, ErrInvalidOutput
	}
	messages := []message{{"system", request.prompt}, {"user", string(input)}}
	body := map[string]any{"model": p.model}
	switch p.protocol {
	case Claude:
		body["system"], body["messages"], body["max_tokens"] = request.prompt, messages[1:], request.MaxOutput()
		body["output_config"] = map[string]any{"format": map[string]any{"type": "json_schema", "schema": format.Schema.Body}}
	case Gemini:
		body = map[string]any{
			"systemInstruction": geminiContent(request.prompt),
			"contents":          []any{geminiContent(string(input))},
			"generationConfig": map[string]any{"maxOutputTokens": request.MaxOutput(),
				"responseMimeType": "application/json", "responseJsonSchema": format.Schema.Body},
		}
	default:
		body["messages"] = messages
		if p.jsonMode {
			// JSON mode still receives the exact output contract and is validated locally.
			messages[0].Content += "\nReturn only JSON matching this schema: " + string(format.Schema.Body)
			body["response_format"] = map[string]string{"type": "json_object"}
		} else {
			body["response_format"] = request.schema()
		}
		if p.legacyLimit {
			body["max_tokens"] = request.MaxOutput()
		} else {
			body["max_completion_tokens"] = request.MaxOutput()
		}
		if p.base == AvalAIBase || p.base == "https://api.openai.com/v1" {
			body["store"] = false
		}
	}
	return json.Marshal(body)
}

func geminiContent(text string) map[string]any {
	return map[string]any{"parts": []map[string]string{{"text": text}}}
}

type managedResult struct {
	Choices []struct {
		Finish  string `json:"finish_reason"`
		Message message
	}
	Usage      json.RawMessage
	Stop       string `json:"stop_reason"`
	Content    []struct{ Type, Text string }
	Candidates []struct {
		Finish  string `json:"finishReason"`
		Content struct {
			Parts []struct {
				Text    string
				Thought bool
			}
		}
	}
	GeminiUsage *struct {
		Input   int32 `json:"promptTokenCount"`
		Output  int32 `json:"candidatesTokenCount"`
		Thought int32 `json:"thoughtsTokenCount"`
	} `json:"usageMetadata"`
}

func (r managedResult) normalize(protocol Protocol) (string, *Usage, error) {
	var text strings.Builder
	var usage *Usage
	var finish, success, limit string
	switch protocol {
	case Claude:
		var tokens *struct {
			Input        int32 `json:"input_tokens"`
			CacheRead    int32 `json:"cache_read_input_tokens"`
			CacheCreated int32 `json:"cache_creation_input_tokens"`
			Output       int32 `json:"output_tokens"`
		}
		if json.Unmarshal(r.Usage, &tokens) == nil && tokens != nil {
			usage = &Usage{tokens.Input + tokens.CacheRead + tokens.CacheCreated, tokens.Output}
		}
		finish, success, limit = r.Stop, "end_turn", "max_tokens"
		for _, part := range r.Content {
			if part.Type == "text" {
				text.WriteString(part.Text)
			}
		}
	case Gemini:
		if r.GeminiUsage != nil {
			usage = &Usage{r.GeminiUsage.Input, r.GeminiUsage.Output + r.GeminiUsage.Thought}
		}
		if len(r.Candidates) != 1 {
			return "", usage, ErrInvalidOutput
		}
		finish, success, limit = r.Candidates[0].Finish, "STOP", "MAX_TOKENS"
		for _, part := range r.Candidates[0].Content.Parts {
			if !part.Thought {
				text.WriteString(part.Text)
			}
		}
	default:
		_ = json.Unmarshal(r.Usage, &usage)
		if len(r.Choices) != 1 || r.Choices[0].Message.Role != "assistant" {
			return "", usage, ErrInvalidOutput
		}
		finish, success, limit = r.Choices[0].Finish, "stop", "length"
		text.WriteString(r.Choices[0].Message.Content)
	}
	if finish == limit {
		return "", usage, ErrOutputLimit
	}
	if finish != success || text.Len() == 0 {
		return "", usage, ErrInvalidOutput
	}
	if usage != nil && (usage.InputTokens <= 0 || usage.OutputTokens <= 0) {
		usage = nil
	}
	return text.String(), usage, nil
}
