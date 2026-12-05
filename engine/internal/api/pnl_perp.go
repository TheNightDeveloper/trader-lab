package api

import (
	"context"
	"errors"
	"time"

	"connectrpc.com/connect"

	labv1 "tradinglab/engine/internal/gen/lab/v1"
	"tradinglab/engine/internal/instrument"
	"tradinglab/engine/internal/money"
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
	res := &labv1.CalculatePerpetualResponse{
		EntryNotional: usdtP(r.Notional), InitialMargin: usdtP(r.InitialMargin),
		Gross: usdtP(r.Gross), Fees: usdtP(r.Fees), Funding: usdtP(s.Funding), Net: usdtP(r.Net),
		MarginRoi: ratioP(r.MarginROI), AccountReturn: ratioP(r.AccountReturn),
	}
	if m.GetMarkScenario() != nil {
		res.MarkAssessment, err = assessPerpetualMark(s, m.GetMarkScenario())
		if err != nil {
			return nil, err
		}
	}
	return connect.NewResponse(res), nil
}

func assessPerpetualMark(s perp.Scenario, in *labv1.PerpetualMarkScenario) (*labv1.PerpetualMarkAssessment, error) {
	date := in.GetOpenedOnUtc()
	opened, err := time.Parse(time.DateOnly, date)
	if err != nil || opened.Format(time.DateOnly) != date || opened.Year() < 1 {
		return nil, invalid("opened_on_utc: want YYYY-MM-DD")
	}
	mark, present, err := usdtIn(in.GetMark(), "mark")
	if err != nil {
		return nil, invalid(err.Error())
	}
	if !present || mark.V <= 0 {
		return nil, invalid("mark: positive USDT price is required")
	}
	funding, present, err := usdtIn(in.GetIsolatedFunding(), "isolated_funding")
	if err != nil {
		return nil, invalid(err.Error())
	}
	if !present && in.GetIsolatedFunding() != nil {
		return nil, invalid("isolated_funding: units are required")
	}

	unavailable := func(reason string) (*labv1.PerpetualMarkAssessment, error) {
		return &labv1.PerpetualMarkAssessment{UnavailableReason: reason}, nil
	}
	schedule, ok := perp.HistoricalMarginSchedule(instrument.BinanceUSDMBTC, opened, opened.AddDate(0, 0, 1))
	if !ok {
		return unavailable("جدول تاریخی مارجین برای تاریخ ورود در دسترس نیست")
	}
	position, err := perp.OpenIsolatedPosition(s, schedule)
	switch {
	case errors.Is(err, perp.ErrTierLeverage):
		return unavailable("اهرم از سقف طبقهٔ ارزش اسمی ورود بیشتر است")
	case errors.Is(err, perp.ErrMarginNotional):
		return unavailable("ارزش اسمی ورود خارج از محدودهٔ جدول تاریخی است")
	case err != nil:
		return nil, reportErr(err)
	}
	position, err = position.WithFunding(funding.V)
	if errors.Is(err, money.ErrOverflow) {
		return unavailable("وثیقهٔ ایزوله از محدودهٔ عددی موتور خارج است")
	}
	if err != nil {
		return nil, reportErr(err)
	}
	atMark, err := position.AssessMark(mark.V)
	if errors.Is(err, perp.ErrMarginNotional) || errors.Is(err, money.ErrOverflow) {
		return unavailable("ارزیابی در قیمت Mark واردشده از محدودهٔ محاسبه خارج است")
	}
	if err != nil {
		return nil, reportErr(err)
	}
	result := &labv1.PerpetualMarkAssessment{
		ScheduleRevision: schedule.Revision(), Policy: perp.IsolatedMarkPolicy,
		Collateral: usdtP(atMark.Collateral), EquityAtMark: usdtP(atMark.Equity),
		MaintenanceMargin: usdtP(atMark.Maintenance), Triggered: atMark.Triggered,
		FreeAfterOpen: usdtP(position.FreeAfterOpen()),
	}
	if atMark.TriggerMark != 0 {
		result.TriggerMark = usdtP(atMark.TriggerMark)
	}
	return result, nil
}
