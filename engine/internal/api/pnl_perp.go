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
		return nil, invalid("جهت موقعیت باید Long یا Short باشد.")
	}
	for _, field := range []struct {
		label    string
		in       *labv1.Money
		out      *int64
		optional bool
	}{
		{"قیمت ورود", m.GetEntry(), &s.Entry, false},
		{"قیمت خروج", m.GetExit(), &s.Exit, false},
		{"موجودی حساب", m.GetAccountEquity(), &s.Account, false},
		{"Funding خالص", m.GetFunding(), &s.Funding, true},
	} {
		amount, present, err := usdtIn(field.in, field.label)
		if err != nil {
			return nil, invalid(field.label + " را به USDT و حداکثر با ۸ رقم اعشار وارد کنید.")
		}
		if !present && (field.in != nil || !field.optional) {
			return nil, invalid(field.label + " را وارد کنید.")
		}
		*field.out = amount.V
	}
	qty := m.GetQty()
	var err error
	s.Qty, err = scaled(qty.GetUnits(), qty.GetScale(), instrument.Scale)
	if err != nil {
		return nil, invalid("مقدار BTC را با حداکثر ۸ رقم اعشار وارد کنید.")
	}
	fee, present, err := ratioIn(m.GetFee(), "fee")
	if err != nil {
		return nil, invalid("کارمزد را به‌صورت کسر و با حداکثر ۶ رقم اعشار وارد کنید.")
	}
	if !present && m.GetFee() != nil {
		return nil, invalid("مقدار کارمزد را وارد کنید.")
	}
	s.Fee = fee
	r, err := perp.Calculate(s)
	if errors.Is(err, perp.ErrInput) {
		return nil, invalid("قیمت‌ها، مقدار BTC، اهرم و کارمزد را بررسی کنید. موجودی حساب باید مارجین اولیه و کارمزد ورود را پوشش دهد.")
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
		return nil, invalid("تاریخ ورود را به شکل YYYY-MM-DD وارد کنید.")
	}
	mark, present, err := usdtIn(in.GetMark(), "mark")
	if err != nil {
		return nil, invalid("قیمت Mark را به USDT و حداکثر با ۸ رقم اعشار وارد کنید.")
	}
	if !present || mark.V <= 0 {
		return nil, invalid("قیمت Mark باید به USDT و بزرگ‌تر از صفر باشد.")
	}
	funding, present, err := usdtIn(in.GetIsolatedFunding(), "isolated_funding")
	if err != nil {
		return nil, invalid("مقدار Funding وثیقه را به USDT و حداکثر با ۸ رقم اعشار وارد کنید.")
	}
	if !present && in.GetIsolatedFunding() != nil {
		return nil, invalid("مقدار Funding وثیقه را وارد کنید.")
	}

	unavailable := func(reason string) (*labv1.PerpetualMarkAssessment, error) {
		return &labv1.PerpetualMarkAssessment{UnavailableReason: reason}, nil
	}
	schedule, ok := perp.HistoricalMarginSchedule(instrument.BinanceUSDMBTC, opened, opened.AddDate(0, 0, 1))
	if !ok {
		return unavailable("جدول مارجین تاریخی برای این تاریخ ورود در دسترس نیست.")
	}
	position, err := perp.OpenIsolatedPosition(s, schedule)
	switch {
	case errors.Is(err, perp.ErrTierLeverage):
		return unavailable("اهرم از سقف مجاز برای این طبقهٔ ارزش اسمی بیشتر است.")
	case errors.Is(err, perp.ErrMarginNotional):
		return unavailable("ارزش اسمی ورود از محدودهٔ جدول مارجین تاریخی بیشتر است.")
	case err != nil:
		return nil, reportErr(err)
	}
	position, err = position.WithFunding(funding.V)
	if errors.Is(err, money.ErrOverflow) {
		return unavailable("وثیقهٔ ایزوله از محدودهٔ عددی محاسبه خارج است.")
	}
	if err != nil {
		return nil, reportErr(err)
	}
	atMark, err := position.AssessMark(mark.V)
	if errors.Is(err, perp.ErrMarginNotional) || errors.Is(err, money.ErrOverflow) {
		return unavailable("قیمت Mark واردشده از محدودهٔ محاسبه خارج است.")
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
