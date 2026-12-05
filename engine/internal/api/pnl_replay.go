package api

import (
	"context"
	"encoding/hex"
	"errors"
	"time"

	"connectrpc.com/connect"
	"github.com/jackc/pgx/v5"

	labv1 "tradinglab/engine/internal/gen/lab/v1"
	"tradinglab/engine/internal/instrument"
	"tradinglab/engine/internal/jobs"
	"tradinglab/engine/internal/money"
	"tradinglab/engine/internal/perp"
	"tradinglab/engine/internal/store/db"
)

func (h *Pnl) ReplayPerpetual(ctx context.Context, req *connect.Request[labv1.ReplayPerpetualRequest]) (*connect.Response[labv1.ReplayPerpetualResponse], error) {
	m := req.Msg
	for _, id := range []string{m.GetArchiveId(), m.GetFundingEvidenceId()} {
		if _, err := hex.DecodeString(id); len(id) != 64 || err != nil {
			return nil, invalid("شناسهٔ آرشیو یا شناسهٔ تأیید Funding معتبر نیست.")
		}
	}
	from, until := time.UnixMilli(m.GetFromUnixMs()).UTC(), time.UnixMilli(m.GetUntilUnixMs()).UTC()
	if !from.Before(until) || !from.Equal(from.Truncate(time.Minute)) || !until.Equal(until.Truncate(time.Minute)) {
		return nil, invalid("زمان شروع باید پیش از زمان پایان باشد و هر دو روی ابتدای یک دقیقهٔ UTC قرار بگیرند.")
	}
	spec := perp.ReplaySpec{From: from, Until: until}
	p := &spec.Position
	switch m.GetSide() {
	case labv1.PerpetualSide_PERPETUAL_SIDE_LONG:
		p.Side = perp.Long
	case labv1.PerpetualSide_PERPETUAL_SIDE_SHORT:
		p.Side = perp.Short
	default:
		return nil, invalid("جهت موقعیت باید Long یا Short باشد.")
	}
	switch m.GetStopBasis() {
	case labv1.PerpetualStopBasis_PERPETUAL_STOP_BASIS_LAST:
		spec.Basis = perp.LastStop
	case labv1.PerpetualStopBasis_PERPETUAL_STOP_BASIS_MARK:
		spec.Basis = perp.MarkStop
	default:
		return nil, invalid("مبنای حد ضرر باید Last یا Mark باشد.")
	}
	for _, field := range []struct {
		label string
		input *labv1.Money
		value *int64
	}{
		{"موجودی حساب", m.GetAccountEquity(), &p.Account},
		{"قیمت حد ضرر", m.GetStop(), &spec.Stop},
	} {
		n, present, err := usdtIn(field.input, field.label)
		if err != nil || !present || n.V <= 0 {
			return nil, invalid(field.label + " را به USDT و با مقدار مثبت وارد کنید.")
		}
		*field.value = n.V
	}
	var limits *perp.RiskLimits
	if risk := m.GetRiskLimits(); risk != nil {
		if m.GetQty() != nil || spec.Basis != perp.MarkStop {
			return nil, invalid("برای محاسبهٔ اندازه، Mark را مبنای حد ضرر بگذارید و اندازهٔ موقعیت را خالی بگذارید.")
		}
		loss, lossSet, err := usdtIn(risk.GetLossBudget(), "loss_budget")
		if err != nil || !lossSet || loss.V <= 0 || loss.V > p.Account {
			return nil, invalid("بودجهٔ زیان باید بیشتر از صفر و حداکثر برابر با موجودی حساب باشد.")
		}
		fill, fillSet, err := usdtIn(risk.GetLastFillAtStop(), "last_fill_at_stop")
		if err != nil || !fillSet || fill.V <= 0 {
			return nil, invalid("قیمت فرضی خروج بر پایهٔ Last باید به USDT و بزرگ‌تر از صفر باشد.")
		}
		buffer, bufferSet, err := ratioIn(risk.GetMarkBuffer(), "mark_buffer")
		if err != nil || !bufferSet || buffer <= 0 || buffer >= money.RatioOne {
			return nil, invalid("فاصلهٔ ایمنی باید بیشتر از صفر و کمتر از ۱۰٬۰۰۰ bps باشد.")
		}
		limits = &perp.RiskLimits{LossBudget: loss.V, LastFillAtStop: fill.V, MarkBuffer: buffer}
	} else {
		qty := m.GetQty()
		size, err := scaled(qty.GetUnits(), qty.GetScale(), instrument.Scale)
		if err != nil || size <= 0 {
			return nil, invalid("اندازهٔ BTC باید مثبت و حداکثر با ۸ رقم اعشار باشد.")
		}
		p.Qty = size
	}
	p.Leverage = m.GetLeverage()
	fee, present, err := ratioIn(m.GetFee(), "fee")
	if err != nil || (!present && m.GetFee() != nil) || fee < 0 || fee >= money.RatioOne {
		return nil, invalid("کارمزد هر سمت باید از صفر تا کمتر از ۱۰٬۰۰۰ bps باشد.")
	}
	p.Fee = fee
	if reduction := m.GetReduction(); reduction != nil {
		spec.ReduceAt = time.UnixMilli(reduction.GetAtUnixMs()).UTC()
		q := reduction.GetQty()
		spec.ReduceQty, err = scaled(q.GetUnits(), q.GetScale(), instrument.Scale)
		if err != nil || spec.ReduceQty <= 0 || (limits == nil && spec.ReduceQty >= p.Qty) ||
			!spec.ReduceAt.After(from) || !spec.ReduceAt.Before(until) ||
			!spec.ReduceAt.Equal(spec.ReduceAt.Truncate(time.Minute)) {
			return nil, invalid("اندازهٔ خروج باید مثبت و از موقعیت کوچک‌تر باشد. زمان خروج باید در بازهٔ بازپخش و روی ابتدای دقیقهٔ UTC باشد.")
		}
	}
	q := h.Svc.Store.Queries
	archive, err := q.ReadPerpetualMonth(ctx, m.GetArchiveId())
	if errors.Is(err, pgx.ErrNoRows) {
		return nil, connect.NewError(connect.CodeNotFound, errors.New("آرشیو پیدا نشد."))
	}
	if err != nil {
		return nil, err
	}
	if from.Before(archive.RangeFrom) || until.After(archive.RangeTo) {
		return nil, invalid("بازهٔ بازپخش باید داخل ماه آرشیو باشد.")
	}
	schedule, ok := perp.HistoricalMarginSchedule(archive.Instrument, archive.RangeFrom, archive.RangeTo)
	if !ok {
		return nil, connect.NewError(connect.CodeFailedPrecondition, errors.New("جدول مارجین برای تمام ماه این آرشیو تأیید نشده است."))
	}
	if h.Limiter != nil {
		if err := h.Limiter.Acquire(ctx); err != nil {
			return nil, err
		}
		defer h.Limiter.Release()
	}
	bytes, err := jobs.WorkBytes(int64(until.Sub(from)/time.Minute), 0, 1)
	if err != nil {
		return nil, reportErr(err)
	}
	release, err := h.Svc.Memory.Reserve(ctx, bytes)
	if err != nil {
		return nil, reportErr(err)
	}
	defer release()
	funding, err := replayFunding(ctx, q, archive, m.GetFundingEvidenceId(), from, until)
	if err != nil {
		return nil, err
	}
	rows, err := q.PerpetualReplayMinutes(ctx, db.PerpetualReplayMinutesParams{MonthID: archive.ID, StartAt: from, EndAt: until})
	if err != nil {
		return nil, err
	}
	if int64(len(rows)) != int64(until.Sub(from)/time.Minute) {
		return nil, connect.NewError(connect.CodeFailedPrecondition, errors.New("کندل‌های یک‌دقیقه‌ای این بازه کامل نیستند."))
	}
	bars := make([]perp.ReplayMinute, len(rows))
	for i, b := range rows {
		bars[i] = perp.ReplayMinute{
			At: b.OpenTime, LastOpen: b.LastO, LastHigh: b.LastH, LastLow: b.LastL, LastClose: b.LastC,
			MarkOpen: b.MarkO, MarkHigh: b.MarkH, MarkLow: b.MarkL,
		}
	}
	var sizing *labv1.PerpetualRiskSize
	if limits != nil {
		p.Entry = bars[0].LastOpen
		size, err := perp.SizeForStop(*p, bars[0].MarkOpen, spec.Stop, *limits, schedule)
		if errors.Is(err, perp.ErrInput) || errors.Is(err, money.ErrOverflow) {
			return nil, invalid(err.Error())
		}
		if err != nil {
			return nil, reportErr(err)
		}
		p.Qty = size.Qty
		sizing = &labv1.PerpetualRiskSize{
			Qty: decP(size.Qty, instrument.Scale), ModeledLoss: usdtP(size.ModeledLoss), BufferMark: usdtP(size.BufferMark),
		}
	}
	r, err := perp.Replay(spec, schedule, bars, funding)
	switch {
	case errors.Is(err, perp.ErrReplayCoverage):
		return nil, connect.NewError(connect.CodeFailedPrecondition, errors.New("کندل‌های یک‌دقیقه‌ای این بازه کامل نیستند."))
	case errors.Is(err, perp.ErrInput):
		return nil, invalid("شرایط اندازهٔ موقعیت، حد ضرر و خروج جزئی را بررسی کنید.")
	case errors.Is(err, perp.ErrTierLeverage):
		return nil, invalid("اهرم واردشده از سقف مجاز برای ارزش اسمی موقعیت بیشتر است.")
	case errors.Is(err, perp.ErrMarginNotional):
		return nil, invalid("ارزش اسمی موقعیت از محدودهٔ جدول مارجین تاریخی بیشتر است.")
	case errors.Is(err, money.ErrOverflow):
		return nil, connect.NewError(connect.CodeOutOfRange, errors.New("مقدار از محدودهٔ محاسبه خارج است."))
	case err != nil:
		return nil, reportErr(err)
	}
	out := &labv1.ReplayPerpetualResponse{
		ArchiveId: archive.ID, FundingEvidenceId: m.GetFundingEvidenceId(),
		ScheduleRevision: schedule.Revision(), Policy: perp.ReplayPolicy, RiskSize: sizing,
		EntryNotional: usdtP(r.EntryNotional), InitialMargin: usdtP(r.InitialMargin), FinalBalance: usdtP(r.FinalBalance),
		Gross: usdtP(r.Gross), Fees: usdtP(r.Fees), Funding: usdtP(r.Funding), Deficit: usdtP(r.Deficit),
	}
	for _, e := range r.Events {
		out.Events = append(out.Events, &labv1.PerpetualReplayEvent{
			AtUnixMs: ms(e.At), Kind: e.Kind, Qty: decP(e.Qty, instrument.Scale), Price: usdtP(e.Price),
			Gross: usdtP(e.Gross), Fee: usdtP(e.Fee), Funding: usdtP(e.Funding), Deficit: usdtP(e.Deficit),
			StopAlsoTouched: e.StopAlsoTouched,
		})
	}
	return connect.NewResponse(out), nil
}

func replayFunding(ctx context.Context, q *db.Queries, archive db.PerpetualMonth, evidenceID string, from, until time.Time) ([]perp.Settlement, error) {
	incomplete := connect.NewError(connect.CodeFailedPrecondition, errors.New("تأیید کامل تسویه‌های Funding برای همین نسخهٔ آرشیو لازم است."))
	evidence, err := q.ReadPerpetualFundingEvidence(ctx, evidenceID)
	if errors.Is(err, pgx.ErrNoRows) {
		return nil, incomplete
	}
	if err != nil {
		return nil, err
	}
	if evidence.MonthID != archive.ID || evidence.SettlementCount != archive.FundingCount {
		return nil, incomplete
	}
	rates, err := q.PerpetualFundingRates(ctx, archive.ID)
	if err != nil {
		return nil, err
	}
	rows, err := q.PerpetualReplaySettlements(ctx, evidenceID)
	if err != nil {
		return nil, err
	}
	if len(rows) != int(evidence.SettlementCount) || len(rates) != len(rows) {
		return nil, incomplete
	}
	var funding []perp.Settlement
	for i, row := range rows {
		rate := rates[i]
		if row.Rate != rate.Rate || row.SettledAt.Sub(rate.ReportedAt.Round(time.Hour)).Abs() > time.Second {
			return nil, incomplete
		}
		if !row.SettledAt.Before(from) && row.SettledAt.Before(until) {
			funding = append(funding, perp.Settlement{At: row.SettledAt, Rate: row.Rate, Mark: row.Mark})
		}
	}
	return funding, nil
}
