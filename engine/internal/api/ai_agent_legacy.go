package api

import (
	"context"
	"errors"
	"time"

	"connectrpc.com/connect"

	"tradinglab/engine/internal/assistant"
	labv1 "tradinglab/engine/internal/gen/lab/v1"
)

// Keep existing AvalAI clients working with the reserved migrated connection.
func (a *Assistant) SetAvalAiKey(ctx context.Context, req *connect.Request[labv1.SetAvalAiKeyRequest]) (*connect.Response[labv1.SetAvalAiKeyResponse], error) {
	s, err := readAgentSettings(ctx, a.Store.Queries)
	if err != nil {
		return nil, err
	}
	c := legacyConnection()
	if i := s.connection(c.ID); i >= 0 {
		c = s.Connections[i]
	}
	switch change := req.Msg.GetChange().(type) {
	case *labv1.SetAvalAiKeyRequest_ApiKey:
		if err := a.replaceAgentKey(ctx, &c, change.ApiKey); err != nil {
			return nil, err
		}
		if err := a.validateLegacyModels(ctx, c); err != nil {
			return nil, err
		}
	case *labv1.SetAvalAiKeyRequest_Remove:
		if !change.Remove {
			return nil, invalid("حذف کلید تأیید نشده است")
		}
		c.Key, c.Models, c.Enabled, c.Catalog = nil, nil, false, false
		if s.Default.Connection == legacyAvalAI {
			s.Enabled = false
		}
	default:
		return nil, invalid("تغییر کلید مشخص نشده است")
	}
	saveConnection(&s, c)
	if err := a.saveAgentSettings(ctx, s); err != nil {
		return nil, err
	}
	return connect.NewResponse(&labv1.SetAvalAiKeyResponse{Settings: a.settingsResponse(s)}), nil
}

func (a *Assistant) ListAvalAiModels(ctx context.Context, _ *connect.Request[labv1.ListAvalAiModelsRequest]) (*connect.Response[labv1.ListAvalAiModelsResponse], error) {
	out, err := a.listConnectionModels(ctx, legacyAvalAI)
	if err != nil {
		return nil, err
	}
	return connect.NewResponse(&labv1.ListAvalAiModelsResponse{ModelIds: out.ModelIds}), nil
}

func (a *Assistant) UpdateAiAgentSettings(ctx context.Context, req *connect.Request[labv1.UpdateAiAgentSettingsRequest]) (*connect.Response[labv1.UpdateAiAgentSettingsResponse], error) {
	s, err := readAgentSettings(ctx, a.Store.Queries)
	if err != nil {
		return nil, err
	}
	i := s.connection(legacyAvalAI)
	if i < 0 {
		return nil, missingConnection()
	}
	c := s.Connections[i]
	c.Models = nil
	m := req.Msg
	if m.DailyRequests < 0 || len(m.AllowedModels) > 24 {
		return nil, invalid("سقف یا فهرست مدل‌ها معتبر نیست")
	}
	for _, id := range m.AllowedModels {
		if !assistant.ValidAvalAIModel(id) || c.model(id) >= 0 {
			return nil, invalid("شناسه‌های مدل باید معتبر و یکتا باشند")
		}
		c.Models = append(c.Models, agentModel{ID: id})
	}
	if (m.DefaultModel != "" && c.model(m.DefaultModel) < 0) || (m.Enabled && m.DefaultModel == "") {
		return nil, invalid("مدل پیش‌فرض معتبر نیست")
	}
	if err := a.validateLegacyModels(ctx, c); err != nil {
		return nil, err
	}
	c.Enabled, c.Daily = m.Enabled, m.DailyRequests
	saveConnection(&s, c)
	s.Enabled = m.Enabled
	if m.DefaultModel != "" {
		s.Default = agentModelRef{legacyAvalAI, m.DefaultModel}
	}
	if err := a.saveAgentSettings(ctx, s); err != nil {
		return nil, err
	}
	return connect.NewResponse(&labv1.UpdateAiAgentSettingsResponse{Settings: a.settingsResponse(s)}), nil
}

func (a *Assistant) validateLegacyModels(ctx context.Context, c agentConnection) error {
	if len(c.Models) == 0 {
		return nil
	}
	key, err := a.agentKey(c)
	if err != nil {
		return err
	}
	check, cancel := context.WithTimeout(ctx, 10*time.Second)
	defer cancel()
	provider := assistant.NewAvalAI(key, "", a.ProviderHTTP)
	for _, m := range c.Models {
		ok, err := provider.SupportsSchema(check, m.ID)
		if err != nil {
			return catalogError(err)
		}
		if !ok {
			return connect.NewError(connect.CodeInvalidArgument, errors.New("مدل "+m.ID+" از خروجی ساختاریافته پشتیبانی نمی‌کند"))
		}
	}
	return nil
}
