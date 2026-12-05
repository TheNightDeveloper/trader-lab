package data

import (
	"context"
	"crypto/sha256"
	"encoding/json"
	"errors"
	"fmt"
	"net/url"
	"strconv"
	"time"

	"github.com/jackc/pgx/v5"

	"tradinglab/engine/internal/instrument"
	"tradinglab/engine/internal/money"
	"tradinglab/engine/internal/store/db"
)

const (
	futuresBaseURL    = "https://fapi.binance.com"
	fundingSlotJitter = time.Second
)

var (
	ErrFundingEvidence           = errors.New("perpetual history: settlement evidence does not match the archive")
	ErrFundingHistoryUnavailable = errors.New("perpetual history: source unavailable")

	// A full-month query can fall in Binance's heavier 100 requests per five minutes tier.
	fundingHistoryRequests = newRequestPolicy(12*time.Second, 4*time.Second, 1)
)

// VerifyPerpetualFunding attaches a complete, independently fetched settlement
// snapshot to one immutable archive. Disagreement leaves all previous evidence intact.
func (im Importer) VerifyPerpetualFunding(ctx context.Context, archiveID string) (db.PerpetualFundingEvidence, error) {
	archive, err := im.Store.ReadPerpetualMonth(ctx, archiveID)
	if err != nil {
		return db.PerpetualFundingEvidence{}, err
	}
	expected, err := im.Store.PerpetualFundingRates(ctx, archive.ID)
	if err != nil {
		return db.PerpetualFundingEvidence{}, err
	}
	if archive.Instrument != BinanceUSDMBTC || len(expected) == 0 || len(expected) != int(archive.FundingCount) {
		return db.PerpetualFundingEvidence{}, ErrFundingEvidence
	}

	base := im.FuturesBaseURL
	if base == "" {
		base = futuresBaseURL
	}
	query := url.Values{
		"symbol":    {"BTCUSDT"},
		"startTime": {strconv.FormatInt(archive.RangeFrom.Add(-fundingSlotJitter).UnixMilli(), 10)},
		"endTime":   {strconv.FormatInt(archive.RangeTo.Add(-fundingSlotJitter-time.Millisecond).UnixMilli(), 10)},
		"limit":     {"1000"}, // at most 744 hourly settlements in a UTC month
	}
	body, err := fundingHistoryRequests.get(ctx, im.HTTP, base+"/fapi/v1/fundingRate?"+query.Encode(), 1<<20)
	if err != nil {
		return db.PerpetualFundingEvidence{}, errors.Join(ErrFundingHistoryUnavailable, err)
	}
	rows, err := matchPerpetualFunding(body, expected)
	if err != nil {
		return db.PerpetualFundingEvidence{}, err
	}
	sourceSHA := fmt.Sprintf("%x", sha256.Sum256(body))
	digest := sha256.Sum256(fmt.Appendf(nil, "perpetual-funding-evidence/v1\n%s\n%s", archive.ID, sourceSHA))
	id := fmt.Sprintf("%x", digest)
	var row db.PerpetualFundingEvidence
	err = im.Store.InTx(ctx, func(q *db.Queries) error {
		row, err = q.InsertPerpetualFundingEvidence(ctx, db.InsertPerpetualFundingEvidenceParams{
			ID: id, MonthID: archive.ID, SourceSha: sourceSHA, SettlementCount: int32(len(rows)),
		})
		if errors.Is(err, pgx.ErrNoRows) {
			row, err = q.ReadPerpetualFundingEvidence(ctx, id)
			return err
		}
		if err != nil {
			return err
		}
		for i := range rows {
			rows[i].EvidenceID = id
		}
		_, err = q.CopyPerpetualFundingSettlements(ctx, rows)
		return err
	})
	if err != nil {
		return db.PerpetualFundingEvidence{}, fmt.Errorf("store perpetual funding evidence: %w", err)
	}
	return row, nil
}

// Binance history returns the charge's actual funding timestamp and mark.
// Match normalized UTC slots, but retain that source timestamp in the result.
func matchPerpetualFunding(body []byte, expected []db.PerpetualFundingRatesRow) ([]db.CopyPerpetualFundingSettlementsParams, error) {
	var history []struct {
		Symbol string `json:"symbol"`
		Time   int64  `json:"fundingTime"`
		Rate   string `json:"fundingRate"`
		Mark   string `json:"markPrice"`
		Type   string `json:"rateType"`
	}
	if err := json.Unmarshal(body, &history); err != nil {
		return nil, fmt.Errorf("%w: %v", ErrFundingEvidence, err)
	}
	if len(history) != len(expected) || len(history) == 0 || len(history) > 31*24 {
		return nil, fmt.Errorf("%w: wanted %d settlements, got %d", ErrFundingEvidence, len(expected), len(history))
	}
	rows := make([]db.CopyPerpetualFundingSettlementsParams, len(history))
	for i, item := range history {
		at := time.UnixMilli(item.Time).UTC()
		slot := expected[i].ReportedAt.Round(time.Hour)
		rate, rateErr := money.Parse(item.Rate, 8)
		mark, markErr := money.Parse(item.Mark, instrument.Scale)
		if item.Symbol != "BTCUSDT" || (item.Type != "" && item.Type != "Regular") ||
			at.Sub(slot).Abs() > fundingSlotJitter ||
			rateErr != nil || rate != expected[i].Rate || markErr != nil || mark <= 0 {
			return nil, fmt.Errorf("%w: unexpected settlement for %s", ErrFundingEvidence, slot)
		}
		rows[i] = db.CopyPerpetualFundingSettlementsParams{SettledAt: at, Rate: rate, Mark: mark}
	}
	return rows, nil
}
