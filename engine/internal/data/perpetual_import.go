package data

import (
	"context"
	"crypto/sha256"
	"errors"
	"fmt"
	"time"

	"github.com/jackc/pgx/v5"

	"tradinglab/engine/internal/store/db"
)

// ImportPerpetualMonth publishes all three verified archives in one transaction.
// Retries with identical inputs return the committed version. A corrected
// archive or changed availability assumption creates another immutable version.
func (im Importer) ImportPerpetualMonth(ctx context.Context, month time.Time) (db.PerpetualMonth, error) {
	release, err := im.Memory.Reserve(ctx, archiveWorkspaceBytes+2*31*1440*1024)
	if err != nil {
		return db.PerpetualMonth{}, err
	}
	defer release()
	m, err := LoadPerpetualMonth(ctx, im.HTTP, im.BaseURL, month, im.Delay)
	if err != nil {
		return db.PerpetualMonth{}, err
	}
	digest := sha256.Sum256(fmt.Appendf(nil, "perpetual-archive/v1\n%s\n%s\n%s\n%s\n%s\n%d",
		m.Instrument, m.From.Format("2006-01"), m.LastSHA, m.MarkSHA, m.FundingSHA, im.Delay))
	id := fmt.Sprintf("%x", digest)
	var row db.PerpetualMonth
	err = im.Store.InTx(ctx, func(q *db.Queries) error {
		row, err = q.InsertPerpetualMonth(ctx, db.InsertPerpetualMonthParams{
			ID: id, Instrument: m.Instrument, RangeFrom: m.From, RangeTo: m.To,
			LastSha: m.LastSHA, MarkSha: m.MarkSHA, FundingSha: m.FundingSHA,
			MinuteCount: int32(len(m.Last)), FundingCount: int32(len(m.Funding)),
		})
		if errors.Is(err, pgx.ErrNoRows) {
			row, err = q.ReadPerpetualMonth(ctx, id)
			return err
		}
		if err != nil {
			return err
		}
		minutes := make([]db.CopyPerpetualMinutesParams, len(m.Last))
		for i, last := range m.Last {
			mark := m.Mark[i]
			minutes[i] = db.CopyPerpetualMinutesParams{
				MonthID: id, OpenTime: last.OpenTime, AvailableAt: last.AvailableAt,
				LastO: last.O.V, LastH: last.H.V, LastL: last.L.V, LastC: last.C.V, LastVolume: last.Volume.V,
				MarkO: mark.O.V, MarkH: mark.H.V, MarkL: mark.L.V, MarkC: mark.C.V, MarkVolume: mark.Volume.V,
			}
		}
		if _, err := q.CopyPerpetualMinutes(ctx, minutes); err != nil {
			return err
		}
		funding := make([]db.CopyPerpetualFundingRatesParams, len(m.Funding))
		for i, rate := range m.Funding {
			funding[i] = db.CopyPerpetualFundingRatesParams{
				MonthID: id, ReportedAt: rate.At, IntervalHours: int32(rate.IntervalHours), Rate: rate.Rate,
			}
		}
		_, err = q.CopyPerpetualFundingRates(ctx, funding)
		return err
	})
	if err != nil {
		return db.PerpetualMonth{}, fmt.Errorf("store perpetual month: %w", err)
	}
	return row, nil
}
