package data

import (
	"strings"
	"testing"
	"time"

	"github.com/stretchr/testify/require"

	"tradinglab/engine/internal/store/db"
)

func TestMatchPerpetualFundingRequiresCompleteSettlementEvidence(t *testing.T) {
	expected := []db.PerpetualFundingRatesRow{
		{ReportedAt: t0.Add(time.Millisecond), Rate: 10000},
		{ReportedAt: t0.Add(8 * time.Hour), Rate: -1000},
	}
	first := `{"symbol":"BTCUSDT","fundingTime":1704067199999,"fundingRate":"0.00010000","markPrice":"42290.12345678"}`
	second := `{"symbol":"BTCUSDT","fundingTime":1704096000002,"fundingRate":"-0.00001000","markPrice":"42510.00","rateType":"Regular"}`
	valid := "[" + first + "," + second + "]"
	rows, err := matchPerpetualFunding([]byte(valid), expected)
	require.NoError(t, err)
	require.Equal(t, []db.CopyPerpetualFundingSettlementsParams{
		{SettledAt: t0.Add(-time.Millisecond), Rate: 10000, Mark: 4229012345678},
		{SettledAt: t0.Add(8*time.Hour + 2*time.Millisecond), Rate: -1000, Mark: 4251000000000},
	}, rows)

	for name, body := range map[string]string{
		"missing":        "[" + first + "]",
		"duplicate":      "[" + first + "," + first + "]",
		"reordered":      "[" + second + "," + first + "]",
		"wrong symbol":   strings.Replace(valid, "BTCUSDT", "ETHUSDT", 1),
		"wrong slot":     strings.Replace(valid, "1704096000002", "1704096001001", 1),
		"different rate": strings.Replace(valid, "-0.00001000", "0", 1),
		"missing mark":   strings.Replace(valid, `,"markPrice":"42510.00"`, "", 1),
		"nonpositive":    strings.Replace(valid, "42510.00", "0", 1),
		"inexact mark":   strings.Replace(valid, "42510.00", "42510.000000001", 1),
		"special":        strings.Replace(valid, "Regular", "Special", 1),
		"malformed":      valid + "[]",
	} {
		t.Run(name, func(t *testing.T) {
			rows, err := matchPerpetualFunding([]byte(body), expected)
			require.ErrorIs(t, err, ErrFundingEvidence)
			require.Empty(t, rows)
		})
	}
}
