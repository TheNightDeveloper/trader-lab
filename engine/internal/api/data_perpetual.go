package api

import (
	"context"
	"encoding/hex"
	"errors"
	"time"

	"connectrpc.com/connect"
	"github.com/jackc/pgx/v5"

	"tradinglab/engine/internal/data"
	labv1 "tradinglab/engine/internal/gen/lab/v1"
	"tradinglab/engine/internal/jobs"
	"tradinglab/engine/internal/perp"
	"tradinglab/engine/internal/store/db"
)

func (d *Data) GetPerpetualMonth(ctx context.Context, req *connect.Request[labv1.GetPerpetualMonthRequest]) (*connect.Response[labv1.GetPerpetualMonthResponse], error) {
	month, err := d.perpetualMonth(req.Msg.GetMonth())
	if err != nil {
		return nil, err
	}
	row, err := d.Store.LatestPerpetualMonth(ctx, db.LatestPerpetualMonthParams{Instrument: data.BinanceUSDMBTC, RangeFrom: month})
	if errors.Is(err, pgx.ErrNoRows) {
		return connect.NewResponse(&labv1.GetPerpetualMonthResponse{}), nil
	}
	if err != nil {
		return nil, err
	}
	return d.perpetualMonthResponse(ctx, row)
}

func (d *Data) ImportPerpetualMonth(ctx context.Context, req *connect.Request[labv1.ImportPerpetualMonthRequest]) (*connect.Response[labv1.ImportPerpetualMonthResponse], error) {
	month, err := d.perpetualMonth(req.Msg.GetMonth())
	if err != nil {
		return nil, err
	}
	ctx, cancel := context.WithTimeout(ctx, 3*time.Minute)
	defer cancel()
	row, err := d.Importer.ImportPerpetualMonth(ctx, month)
	switch {
	case errors.Is(err, data.ErrNotPublished):
		return nil, connect.NewError(connect.CodeFailedPrecondition, errors.New("آرشیو کامل این ماه در بایننس منتشر نشده است"))
	case errors.Is(err, data.ErrGap), errors.Is(err, data.ErrFundingCoverage):
		return nil, connect.NewError(connect.CodeFailedPrecondition, errors.New("پوشش کامل کندل‌ها یا نرخ Funding این ماه تأیید نشد"))
	case errors.Is(err, jobs.ErrMemory), errors.Is(err, data.ErrLimit):
		return nil, reportErr(err)
	case err != nil:
		return nil, err
	}
	return connect.NewResponse(&labv1.ImportPerpetualMonthResponse{Archive: perpetualArchiveP(row)}), nil
}

func (d *Data) perpetualMonth(input string) (time.Time, error) {
	month, err := time.Parse("2006-01", input)
	if err != nil || month.Format("2006-01") != input || month.Year() < 1 ||
		month.AddDate(0, 1, 0).After(d.Clock.Now()) {
		return time.Time{}, invalid("ماه میلادی بسته‌شده را با قالب YYYY-MM وارد کنید")
	}
	return month, nil
}

func (d *Data) VerifyPerpetualFunding(ctx context.Context, req *connect.Request[labv1.VerifyPerpetualFundingRequest]) (*connect.Response[labv1.VerifyPerpetualFundingResponse], error) {
	id := req.Msg.GetArchiveId()
	if len(id) != 64 {
		return nil, invalid("شناسهٔ نسخهٔ آرشیو نامعتبر است")
	}
	if _, err := hex.DecodeString(id); err != nil {
		return nil, invalid("شناسهٔ نسخهٔ آرشیو نامعتبر است")
	}
	ctx, cancel := context.WithTimeout(ctx, 45*time.Second)
	defer cancel()
	row, err := d.Importer.VerifyPerpetualFunding(ctx, id)
	switch {
	case errors.Is(err, pgx.ErrNoRows):
		return nil, connect.NewError(connect.CodeNotFound, errors.New("نسخهٔ آرشیو پیدا نشد"))
	case errors.Is(err, data.ErrFundingEvidence):
		return nil, connect.NewError(connect.CodeFailedPrecondition, errors.New("زمان، نرخ یا قیمت Mark تسویه‌های Funding با پوشش آرشیو تطبیق نداشت"))
	case errors.Is(err, data.ErrLimit):
		return nil, reportErr(err)
	case errors.Is(err, context.Canceled):
		return nil, connect.NewError(connect.CodeCanceled, err)
	case errors.Is(err, context.DeadlineExceeded):
		return nil, connect.NewError(connect.CodeDeadlineExceeded, errors.New("دریافت تاریخچهٔ تسویه بیش از مهلت مجاز طول کشید"))
	case errors.Is(err, data.ErrFundingHistoryUnavailable):
		return nil, connect.NewError(connect.CodeUnavailable, errors.New("تاریخچهٔ تسویه بایننس در دسترس نیست"))
	case err != nil:
		return nil, err
	}
	return connect.NewResponse(&labv1.VerifyPerpetualFundingResponse{FundingEvidence: perpetualFundingEvidenceP(row)}), nil
}

func (d *Data) perpetualMonthResponse(ctx context.Context, row db.PerpetualMonth) (*connect.Response[labv1.GetPerpetualMonthResponse], error) {
	daily, err := d.Store.PerpetualDailyCloses(ctx, row.ID)
	if err != nil {
		return nil, err
	}
	res := &labv1.GetPerpetualMonthResponse{Archive: perpetualArchiveP(row)}
	evidence, err := d.Store.LatestPerpetualFundingEvidence(ctx, row.ID)
	if err != nil && !errors.Is(err, pgx.ErrNoRows) {
		return nil, err
	}
	if err == nil {
		res.FundingEvidence = perpetualFundingEvidenceP(evidence)
	}
	if schedule, ok := perp.HistoricalMarginSchedule(row.Instrument, row.RangeFrom, row.RangeTo); ok {
		res.MarginSchedule, err = perpetualMarginScheduleP(schedule)
		if err != nil {
			return nil, err
		}
	}
	switch {
	case res.FundingEvidence == nil && res.MarginSchedule == nil:
		res.ReplayRestriction = "برای بک‌تست دقیق، قیمت Mark در تسویه‌های Funding و تاریخچهٔ طبقات مارجین لازم‌اند"
	case res.FundingEvidence == nil:
		res.ReplayRestriction = "برای بک‌تست دقیق، قیمت Mark در تسویه‌های Funding لازم است"
	case res.MarginSchedule == nil:
		res.ReplayRestriction = "برای بک‌تست دقیق، طبقات مارجین معتبر برای این بازه لازم‌اند"
	default:
		res.ReplayRestriction = "موتور بک‌تست مشتقات هنوز در دسترس نیست"
	}
	for _, day := range daily {
		res.DailyCloses = append(res.DailyCloses, &labv1.PerpetualDailyClose{
			ClosedAtUnixMs: ms(day.ClosedAt), Last: usdtP(day.LastC), Mark: usdtP(day.MarkC),
		})
	}
	return connect.NewResponse(res), nil
}

func perpetualMarginScheduleP(schedule perp.MarginSchedule) (*labv1.PerpetualMarginSchedule, error) {
	res := &labv1.PerpetualMarginSchedule{
		Revision: schedule.Revision(), Sources: schedule.Sources(),
		FromUnixMs: ms(schedule.From()), UntilUnixMs: ms(schedule.Until()),
	}
	for _, tier := range schedule.Tiers() {
		margin, err := schedule.Maintenance(tier.NotionalCap)
		if err != nil {
			return nil, err
		}
		res.Tiers = append(res.Tiers, &labv1.PerpetualMarginTier{
			NotionalCap: usdtP(tier.NotionalCap), MaxInitialLeverage: tier.MaxLeverage,
			MaintenanceRate: ratioP(tier.Rate), MarginAtCap: usdtP(margin),
		})
	}
	return res, nil
}

func perpetualFundingEvidenceP(row db.PerpetualFundingEvidence) *labv1.PerpetualFundingEvidence {
	return &labv1.PerpetualFundingEvidence{
		Id: row.ID, SettlementCount: row.SettlementCount, SourceSha256: row.SourceSha, VerifiedAtUnixMs: ms(row.VerifiedAt),
	}
}

func perpetualArchiveP(row db.PerpetualMonth) *labv1.PerpetualArchive {
	return &labv1.PerpetualArchive{
		Id: row.ID, Instrument: row.Instrument, FromUnixMs: ms(row.RangeFrom), UntilUnixMs: ms(row.RangeTo),
		MinutesPerSeries: row.MinuteCount, FundingRates: row.FundingCount,
		LastSha256: row.LastSha, MarkSha256: row.MarkSha, FundingSha256: row.FundingSha,
	}
}
