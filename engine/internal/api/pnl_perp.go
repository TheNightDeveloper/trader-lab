package api

import (
	"context"
	"errors"

	"connectrpc.com/connect"

	labv1 "tradinglab/engine/internal/gen/lab/v1"
	"tradinglab/engine/internal/instrument"
	"tradinglab/engine/internal/perp"
)

func (h *Pnl) CalculatePerpetual(_ context.Context, req *connect.Request[labv1.CalculatePerpetualRequest]) (*connect.Response[labv1.CalculatePerpetualResponse], error) {
	m := req.Msg
	s := perp.Scenario{Leverage: m.GetLeverage()}
	switch m.GetSide() {
	case labv1.PerpetualSide_PERPETUAL_SIDE_LONG:
		s.Side = perp.Long
	case labv1.PerpetualSide_PERPETUAL_SIDE_SHORT:
		s.Side = perp.Short
	default:
		return nil, invalid("side must be Long or Short")
	}
	for _, field := range []struct {
		name string
		in   *labv1.Money
		out  *int64
	}{
		{"entry", m.GetEntry(), &s.Entry},
		{"exit", m.GetExit(), &s.Exit},
		{"account_equity", m.GetAccountEquity(), &s.Account},
		{"funding", m.GetFunding(), &s.Funding},
	} {
		amount, present, err := usdtIn(field.in, field.name)
		if err != nil {
			return nil, invalid(err.Error())
		}
		if !present && (field.in != nil || field.name != "funding") {
			return nil, invalid(field.name + ": units are required")
		}
		*field.out = amount.V
	}
	qty := m.GetQty()
	var err error
	s.Qty, err = scaled(qty.GetUnits(), qty.GetScale(), instrument.Scale)
	if err != nil {
		return nil, invalid("qty: " + err.Error())
	}
	fee, present, err := ratioIn(m.GetFee(), "fee")
	if err != nil {
		return nil, invalid(err.Error())
	}
	if !present && m.GetFee() != nil {
		return nil, invalid("fee: units are required")
	}
	s.Fee = fee
	r, err := perp.Calculate(s)
	if errors.Is(err, perp.ErrInput) {
		return nil, invalid(err.Error())
	}
	if err != nil {
		return nil, reportErr(err)
	}
	return connect.NewResponse(&labv1.CalculatePerpetualResponse{
		EntryNotional: usdtP(r.Notional), InitialMargin: usdtP(r.InitialMargin),
		Gross: usdtP(r.Gross), Fees: usdtP(r.Fees), Funding: usdtP(s.Funding), Net: usdtP(r.Net),
		MarginRoi: ratioP(r.MarginROI), AccountReturn: ratioP(r.AccountReturn),
	}), nil
}
