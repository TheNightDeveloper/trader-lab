package perp

import (
	"errors"
	"fmt"
	"math"
	"math/big"

	"tradinglab/engine/internal/money"
)

type RiskLimits struct {
	LossBudget, LastFillAtStop int64
	MarkBuffer                 money.Ratio
}

type RiskSize struct {
	Qty, ModeledLoss, BufferMark int64
}

// SizeForStop finds the greatest permitted quantity using a separate adverse
// Last fill for loss sizing and a buffered Mark for maintenance.
func SizeForStop(s Scenario, mark, stop int64, limits RiskLimits, schedule MarginSchedule) (RiskSize, error) {
	if (s.Side != Long && s.Side != Short) || s.Entry <= 0 || s.Account <= 0 || s.Leverage <= 0 ||
		s.Fee < 0 || s.Fee >= money.RatioOne || mark <= 0 || stop <= 0 || breached(s.Side, mark, stop) ||
		limits.LossBudget <= 0 || limits.LossBudget > s.Account || limits.LastFillAtStop <= 0 ||
		!breached(s.Side, limits.LastFillAtStop, s.Entry) ||
		limits.MarkBuffer <= 0 || limits.MarkBuffer >= money.RatioOne || len(schedule.tiers) == 0 {
		return RiskSize{}, fmt.Errorf("%w: risk sizing requires an adverse Mark stop, Last fill, loss budget and buffer", ErrInput)
	}
	factor := money.RatioOne - money.Ratio(s.Side)*limits.MarkBuffer
	round := money.Floor
	if s.Side == Short {
		round = money.Ceil
	}
	guard, err := factor.Apply(stop, round)
	if err != nil {
		return RiskSize{}, err
	}
	if guard <= 0 {
		return RiskSize{}, fmt.Errorf("%w: buffered Mark price must be positive", ErrInput)
	}
	cap := schedule.tiers[len(schedule.tiers)-1].NotionalCap
	hi, err := money.MulDiv(cap, usdtUnits, max(s.Entry, mark, guard), money.Floor)
	if errors.Is(err, money.ErrOverflow) {
		hi = math.MaxInt64
	} else if err != nil {
		return RiskSize{}, err
	}
	// At fixed prices the modeled loss and maintenance per unit cannot fall as
	// size increases. Use unrounded initial collateral to keep this monotone.
	result := RiskSize{BufferMark: guard}
	for lo := int64(0); lo < hi; {
		s.Qty = lo + (hi-lo)/2 + (hi-lo)%2
		loss, fits, err := sizeFits(s, guard, limits, schedule)
		if err != nil {
			return RiskSize{}, err
		}
		if fits {
			lo = s.Qty
			result.Qty, result.ModeledLoss = s.Qty, loss
		} else {
			hi = s.Qty - 1
		}
	}
	if result.Qty == 0 {
		return RiskSize{}, fmt.Errorf("%w: no quantity fits the loss, margin, leverage and Mark buffer constraints", ErrInput)
	}
	return result, nil
}

func sizeFits(s Scenario, guard int64, limits RiskLimits, schedule MarginSchedule) (int64, bool, error) {
	terms, err := s.opening()
	if errors.Is(err, ErrInput) || errors.Is(err, money.ErrOverflow) {
		return 0, false, nil
	}
	if err != nil {
		return 0, false, err
	}
	tier, err := schedule.tierFor(terms.notional)
	if err != nil || s.Leverage > tier.MaxLeverage {
		return 0, false, err
	}
	gross, fee, err := closingLeg(s.Side, s.Entry, limits.LastFillAtStop, s.Qty, s.Fee)
	if errors.Is(err, money.ErrOverflow) {
		return 0, false, nil
	}
	if err != nil {
		return 0, false, err
	}
	// These comparisons leave only in-budget values for the addition.
	if terms.fee > limits.LossBudget || fee > limits.LossBudget-terms.fee || gross < -(limits.LossBudget-terms.fee-fee) {
		return 0, false, nil
	}
	loss := terms.fee + fee - gross
	unfunded := IsolatedPosition{side: s.Side, entry: s.Entry, qty: s.Qty, schedule: schedule}
	atGuard, err := unfunded.amountsAt(guard)
	if err != nil {
		return 0, false, err
	}
	var needed, margin big.Int
	needed.Sub(&atGuard.maintenance, &atGuard.equity)
	needed.Mul(&needed, big.NewInt(int64(s.Leverage)))
	margin.Mul(big.NewInt(s.Entry), big.NewInt(s.Qty))
	margin.Mul(&margin, big.NewInt(int64(money.RatioOne)))
	return loss, margin.Cmp(&needed) > 0, nil
}
