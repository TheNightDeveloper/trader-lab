package api

import (
	"context"
	"crypto/aes"
	"crypto/cipher"
	"crypto/rand"
	"encoding/base64"
	"encoding/hex"
	"encoding/json"
	"errors"
	"net/http"
	"slices"
	"strings"
	"time"
	"unicode/utf8"

	"connectrpc.com/connect"
	"github.com/jackc/pgx/v5"

	"tradinglab/engine/internal/assistant"
	labv1 "tradinglab/engine/internal/gen/lab/v1"
	"tradinglab/engine/internal/store/db"
)

const (
	agentSettingsKey  = "assistant.connections"
	avalAISettingsKey = "assistant.avalai"
	legacyAvalAI      = "avalai"
)

type avalAISettings struct {
	Version      uint64
	Key          []byte `json:"encrypted_key"`
	Enabled      bool
	DefaultModel string `json:"default_model"`
	Models       []string
	Daily        int32 `json:"daily_requests"`
}

type agentModel struct {
	ID                    string
	JSONMode, LegacyLimit bool
}

type agentModelRef struct {
	Connection, Model string
}

type agentConnection struct {
	ID, Name, Base   string
	Protocol         assistant.Protocol
	Key              []byte
	Enabled, Catalog bool
	Daily            int32
	Models           []agentModel
}

type agentSettings struct {
	Version     uint64
	Enabled     bool
	Default     agentModelRef
	Connections []agentConnection
}

// AgentEncryption generates and prepends a random nonce for each encrypted key.
func AgentEncryption(secret string) (cipher.AEAD, error) {
	key, err := base64.StdEncoding.DecodeString(strings.TrimSpace(secret))
	if err != nil || len(key) != 32 {
		return nil, errors.New("TRADINGLAB_AI_AGENT_ENCRYPTION_KEY must be 32 bytes encoded as base64")
	}
	defer clear(key)
	block, err := aes.NewCipher(key)
	if err != nil {
		return nil, err
	}
	return cipher.NewGCMWithRandomNonce(block)
}

func readAgentSettings(ctx context.Context, q *db.Queries) (agentSettings, error) {
	var s agentSettings
	raw, err := q.GetSetting(ctx, agentSettingsKey)
	if err == nil {
		err = json.Unmarshal(raw, &s)
		return s, err
	}
	if !errors.Is(err, pgx.ErrNoRows) {
		return s, err
	}
	raw, err = q.GetSetting(ctx, avalAISettingsKey)
	if errors.Is(err, pgx.ErrNoRows) {
		return s, nil
	}
	if err != nil {
		return s, err
	}
	var old avalAISettings
	if err := json.Unmarshal(raw, &old); err != nil {
		return s, err
	}
	s.Version, s.Enabled = old.Version, old.Enabled
	if len(old.Key) != 0 {
		c := legacyConnection()
		c.Key, c.Enabled, c.Catalog, c.Daily = old.Key, old.Enabled, true, old.Daily
		for _, id := range old.Models {
			c.Models = append(c.Models, agentModel{ID: id})
		}
		s.Connections = []agentConnection{c}
		if old.DefaultModel != "" {
			s.Default = agentModelRef{legacyAvalAI, old.DefaultModel}
		}
	}
	return s, nil
}

func legacyConnection() agentConnection {
	return agentConnection{ID: legacyAvalAI, Name: "AvalAI", Base: assistant.AvalAIBase, Protocol: assistant.Compatible}
}

func (s agentSettings) connection(id string) int {
	return slices.IndexFunc(s.Connections, func(c agentConnection) bool { return c.ID == id })
}

func (c agentConnection) model(id string) int {
	return slices.IndexFunc(c.Models, func(m agentModel) bool { return m.ID == id })
}

func (s agentSettings) selectable(ref agentModelRef) bool {
	i := s.connection(ref.Connection)
	return i >= 0 && s.Connections[i].Enabled && s.Connections[i].model(ref.Model) >= 0
}

func modelRef(ref *labv1.AiModelRef) agentModelRef {
	return agentModelRef{ref.GetConnectionId(), ref.GetModelId()}
}

func modelRefP(ref agentModelRef) *labv1.AiModelRef {
	return &labv1.AiModelRef{ConnectionId: ref.Connection, ModelId: ref.Model}
}

var agentProtocols = map[labv1.AiProtocol]assistant.Protocol{
	labv1.AiProtocol_AI_PROTOCOL_CHAT_COMPLETIONS: assistant.Compatible,
	labv1.AiProtocol_AI_PROTOCOL_CLAUDE:           assistant.Claude,
	labv1.AiProtocol_AI_PROTOCOL_GEMINI:           assistant.Gemini,
}

func (a *Assistant) settingsResponse(s agentSettings) *labv1.AiAgentSettings {
	reply := &labv1.AiAgentSettings{
		Enabled: s.Enabled, EncryptionReady: a.KeyEncryption != nil,
		LegacyAvailable: a.Provider != nil && a.DailyRequests > 0,
	}
	if s.Default.Model != "" {
		reply.DefaultSelection = modelRefP(s.Default)
	}
	for _, c := range s.Connections {
		item := &labv1.AiConnection{Id: c.ID, Name: c.Name, BaseUrl: c.Base, Enabled: c.Enabled,
			DailyRequests: c.Daily, KeyConfigured: len(c.Key) > 0, CatalogAvailable: c.Catalog}
		for wire, protocol := range agentProtocols {
			if protocol == c.Protocol {
				item.Protocol = wire
				break
			}
		}
		for _, m := range c.Models {
			item.Models = append(item.Models, &labv1.AiConnectionModel{Id: m.ID, JsonMode: m.JSONMode, LegacyTokenLimit: m.LegacyLimit})
		}
		reply.Connections = append(reply.Connections, item)
		if c.ID == legacyAvalAI {
			reply.KeyConfigured, reply.DailyRequests = item.KeyConfigured, item.DailyRequests
			for _, m := range item.Models {
				reply.AllowedModels = append(reply.AllowedModels, m.Id)
			}
		}
	}
	if s.Default.Connection == legacyAvalAI {
		reply.DefaultModel = s.Default.Model
	}
	return reply
}

func (a *Assistant) GetAiAgentSettings(ctx context.Context, _ *connect.Request[labv1.GetAiAgentSettingsRequest]) (*connect.Response[labv1.GetAiAgentSettingsResponse], error) {
	s, err := readAgentSettings(ctx, a.Store.Queries)
	if err != nil {
		return nil, err
	}
	return connect.NewResponse(&labv1.GetAiAgentSettingsResponse{Settings: a.settingsResponse(s)}), nil
}

func (a *Assistant) SaveAiConnection(ctx context.Context, req *connect.Request[labv1.SaveAiConnectionRequest]) (*connect.Response[labv1.SaveAiConnectionResponse], error) {
	s, err := readAgentSettings(ctx, a.Store.Queries)
	if err != nil {
		return nil, err
	}
	m := req.Msg.GetConnection()
	protocol := agentProtocols[m.GetProtocol()]
	base, err := assistant.ProviderBase(protocol, m.GetBaseUrl())
	if err != nil {
		return nil, invalid("آدرس پایه باید HTTPS عمومی و معتبر باشد")
	}
	name := strings.TrimSpace(m.GetName())
	if name == "" || utf8.RuneCountInString(name) > 80 || m.GetDailyRequests() < 0 {
		return nil, invalid("نام اتصال یا سقف روزانه معتبر نیست")
	}
	c := agentConnection{Name: name, Protocol: protocol, Base: base, ID: m.GetId(), Enabled: m.GetEnabled(), Daily: m.GetDailyRequests()}
	if c.ID == "" {
		var random [16]byte
		if _, err := rand.Read(random[:]); err != nil {
			return nil, err
		}
		c.ID = hex.EncodeToString(random[:])
		c.Enabled, c.Daily = false, 0
	} else {
		i := s.connection(c.ID)
		if i < 0 {
			return nil, missingConnection()
		}
		old := s.Connections[i]
		if old.Base != c.Base || old.Protocol != c.Protocol {
			return nil, invalid("برای مقصد تازه یک اتصال جدید بسازید")
		}
		c.Key, c.Catalog = old.Key, old.Catalog
	}
	for _, model := range m.GetModels() {
		id := model.GetId()
		if !assistant.ValidAvalAIModel(id) || c.model(id) >= 0 ||
			(protocol == assistant.Gemini && strings.ContainsAny(id, ":/")) ||
			(protocol != assistant.Compatible && (model.GetJsonMode() || model.GetLegacyTokenLimit())) {
			return nil, invalid("شناسه یا تنظیمات مدل معتبر نیست")
		}
		c.Models = append(c.Models, agentModel{id, model.GetJsonMode(), model.GetLegacyTokenLimit()})
	}
	if len(c.Models) > 100 || (c.Enabled && len(c.Models) == 0) {
		return nil, invalid("برای فعال‌کردن اتصال دست‌کم یک مدل انتخاب کنید")
	}
	if req.Msg.GetApiKey() != "" || len(c.Key) == 0 {
		if err := a.replaceAgentKey(ctx, &c, req.Msg.GetApiKey()); err != nil {
			return nil, err
		}
	}
	if c.Enabled {
		if _, err := a.agentKey(c); err != nil {
			return nil, err
		}
	}
	saveConnection(&s, c)
	if err := a.saveAgentSettings(ctx, s); err != nil {
		return nil, err
	}
	return connect.NewResponse(&labv1.SaveAiConnectionResponse{Settings: a.settingsResponse(s)}), nil
}

func saveConnection(s *agentSettings, c agentConnection) {
	if i := s.connection(c.ID); i >= 0 {
		s.Connections[i] = c
	} else {
		s.Connections = append(s.Connections, c)
	}
	if !s.selectable(s.Default) {
		s.Default = agentModelRef{}
	}
}

func (a *Assistant) DeleteAiConnection(ctx context.Context, req *connect.Request[labv1.DeleteAiConnectionRequest]) (*connect.Response[labv1.DeleteAiConnectionResponse], error) {
	s, err := readAgentSettings(ctx, a.Store.Queries)
	if err != nil {
		return nil, err
	}
	i := s.connection(req.Msg.GetConnectionId())
	if i < 0 {
		return nil, missingConnection()
	}
	s.Connections = slices.Delete(s.Connections, i, i+1)
	if !s.selectable(s.Default) {
		s.Default = agentModelRef{}
	}
	if err := a.saveAgentSettings(ctx, s); err != nil {
		return nil, err
	}
	return connect.NewResponse(&labv1.DeleteAiConnectionResponse{Settings: a.settingsResponse(s)}), nil
}

func (a *Assistant) ListAiConnectionModels(ctx context.Context, req *connect.Request[labv1.ListAiConnectionModelsRequest]) (*connect.Response[labv1.ListAiConnectionModelsResponse], error) {
	reply, err := a.listConnectionModels(ctx, req.Msg.GetConnectionId())
	if err != nil {
		return nil, err
	}
	return connect.NewResponse(reply), nil
}

func (a *Assistant) listConnectionModels(ctx context.Context, id string) (*labv1.ListAiConnectionModelsResponse, error) {
	s, err := readAgentSettings(ctx, a.Store.Queries)
	if err != nil {
		return nil, err
	}
	i := s.connection(id)
	if i < 0 {
		return nil, missingConnection()
	}
	c := s.Connections[i]
	key, err := a.agentKey(c)
	if err != nil {
		return nil, err
	}
	ids, err := a.agentCatalog(ctx, c, key)
	if err != nil && !errors.Is(err, assistant.ErrNoCatalog) {
		return nil, catalogError(err)
	}
	return &labv1.ListAiConnectionModelsResponse{ModelIds: ids, CatalogAvailable: err == nil}, nil
}

func (a *Assistant) SetAiAgentDefault(ctx context.Context, req *connect.Request[labv1.SetAiAgentDefaultRequest]) (*connect.Response[labv1.SetAiAgentDefaultResponse], error) {
	s, err := readAgentSettings(ctx, a.Store.Queries)
	if err != nil {
		return nil, err
	}
	ref := modelRef(req.Msg.GetModel())
	if (ref != (agentModelRef{}) && !s.selectable(ref)) || (req.Msg.GetEnabled() && ref == (agentModelRef{})) {
		return nil, invalid("یک مدل از اتصال فعال انتخاب کنید")
	}
	s.Enabled, s.Default = req.Msg.GetEnabled(), ref
	if err := a.saveAgentSettings(ctx, s); err != nil {
		return nil, err
	}
	return connect.NewResponse(&labv1.SetAiAgentDefaultResponse{Settings: a.settingsResponse(s)}), nil
}

func (a *Assistant) replaceAgentKey(ctx context.Context, c *agentConnection, raw string) error {
	if a.KeyEncryption == nil {
		return agentCredentialError()
	}
	key := strings.TrimSpace(raw)
	if len(key) == 0 || len(key) > 512 || strings.ContainsFunc(key, func(c rune) bool { return c <= ' ' || c >= 127 }) {
		return invalid("کلید API معتبر نیست")
	}
	_, err := a.agentCatalog(ctx, *c, key)
	if err != nil && !errors.Is(err, assistant.ErrNoCatalog) {
		return catalogError(err)
	}
	c.Catalog = err == nil
	c.Key = a.KeyEncryption.Seal(nil, nil, []byte(key), c.keyContext())
	return nil
}

func (a *Assistant) agentCatalog(ctx context.Context, c agentConnection, key string) ([]string, error) {
	check, cancel := context.WithTimeout(ctx, 10*time.Second)
	defer cancel()
	provider, err := assistant.NewManaged(c.Protocol, c.Base, key, "", false, false, a.ProviderHTTP)
	if err != nil {
		return nil, err
	}
	return provider.Models(check)
}

func (c agentConnection) keyContext() []byte {
	// The reserved migrated connection can open the original AvalAI ciphertext.
	if c.ID == legacyAvalAI {
		return []byte(avalAISettingsKey)
	}
	return []byte(agentSettingsKey + "/" + c.ID + "/" + string(c.Protocol) + "/" + c.Base)
}

func (a *Assistant) agentKey(c agentConnection) (string, error) {
	if a.KeyEncryption == nil || len(c.Key) == 0 {
		return "", agentCredentialError()
	}
	key, err := a.KeyEncryption.Open(nil, nil, c.Key, c.keyContext())
	if err != nil {
		return "", agentCredentialError()
	}
	defer clear(key)
	return string(key), nil
}

func (a *Assistant) saveAgentSettings(ctx context.Context, s agentSettings) error {
	version := s.Version
	s.Version++
	raw, err := json.Marshal(s)
	if err != nil {
		return err
	}
	return a.Store.InTx(ctx, func(q *db.Queries) error {
		// Check the revision under the admission lock after network validation.
		if err := q.LockAssistantBudget(ctx); err != nil {
			return err
		}
		current, err := readAgentSettings(ctx, q)
		if err != nil {
			return err
		}
		if current.Version != version {
			return connect.NewError(connect.CodeAborted, errors.New("تنظیمات تغییر کرده است. دوباره بارگیری کنید"))
		}
		if err := q.PutSetting(ctx, db.PutSettingParams{Key: agentSettingsKey, Value: raw}); err != nil {
			return err
		}
		// Once the new config is durable there must be no second copy of a removed key.
		return q.DeleteSetting(ctx, avalAISettingsKey)
	})
}

// MigrateAgentSettings moves the old ciphertext without requiring the engine secret.
func (a *Assistant) MigrateAgentSettings(ctx context.Context) error {
	if _, err := a.Store.GetSetting(ctx, avalAISettingsKey); err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			return nil
		}
		return err
	}
	s, err := readAgentSettings(ctx, a.Store.Queries)
	if err != nil {
		return err
	}
	return a.saveAgentSettings(ctx, s)
}

func missingConnection() error {
	return connect.NewError(connect.CodeNotFound, errors.New("اتصال پیدا نشد"))
}

func agentCredentialError() error {
	return connect.NewError(connect.CodeFailedPrecondition, errors.New("کلید اتصال یا راز رمزگذاری موتور در دسترس نیست"))
}

func catalogError(err error) error {
	var status assistant.CatalogError
	if errors.As(err, &status) {
		switch int(status) {
		case http.StatusUnauthorized, http.StatusForbidden:
			return connect.NewError(connect.CodePermissionDenied, errors.New("ارائه‌دهنده کلید یا دسترسی حساب را تأیید نکرد"))
		case http.StatusNotFound:
			return connect.NewError(connect.CodeNotFound, errors.New("مسیر مدل در ارائه‌دهنده پیدا نشد"))
		case http.StatusTooManyRequests:
			return connect.NewError(connect.CodeResourceExhausted, errors.New("تعداد استعلام‌های ارائه‌دهنده موقتاً محدود شده است"))
		}
	}
	return connect.NewError(connect.CodeUnavailable, errors.New("دریافت فهرست مدل‌ها ناموفق بود. آدرس و دسترسی اتصال را بررسی کنید"))
}
