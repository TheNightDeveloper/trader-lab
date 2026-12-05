package perp

import (
	"errors"
	"math"
	"math/big"

	"tradinglab/engine/internal/money"
)

const IsolatedMarkPolicy = "binance-usdm-isolated-mark/v1"

var ErrTierLeverage = errors.New("perpetual position: leverage above entry tier maximum")

// IsolatedPosition pins the opening schedule and collateral of one position.
type IsolatedPosition struct {
	side          Side
	entry, qty    int64
	collateral    int64
	freeAfterOpen int64
	schedule      MarginSchedule
}

type MarkAssessment struct {
	Collateral, Equity, Maintenance int64
	Triggered                       bool
	TriggerMark                     int64 // zero when no crossing occurs in the supported domain
}

func OpenIsolatedPosition(s Scenario, schedule MarginSchedule) (IsolatedPosition, error) {
	terms, err := s.opening()
	if err != nil {
		return IsolatedPosition{}, err
	}
	tier, err := schedule.tierFor(terms.notional)
	if err != nil {
		return IsolatedPosition{}, err
	}
	if s.Leverage > tier.MaxLeverage {
		return IsolatedPosition{}, ErrTierLeverage
	}
	return IsolatedPosition{
		side: s.Side, entry: s.Entry, qty: s.Qty, collateral: terms.margin,
		freeAfterOpen: s.Account - terms.margin - terms.fee, schedule: schedule,
	}, nil
}

func (p IsolatedPosition) FreeAfterOpen() int64 { return p.freeAfterOpen }

// WithFunding applies a signed cash flow already assigned to this isolated
// wallet. A debit can record a deficit without borrowing from the free balance.
func (p IsolatedPosition) WithFunding(amount int64) (IsolatedPosition, error) {
	collateral, err := money.AddInt64(p.collateral, amount)
	if err != nil {
		return IsolatedPosition{}, err
	}
	p.collateral = collateral
	return p, nil
}

func (p IsolatedPosition) AssessMark(mark int64) (MarkAssessment, error) {
	if mark <= 0 {
		return MarkAssessment{}, ErrInput
	}
	current, err := p.amountsAt(mark)
	if err != nil {
		return MarkAssessment{}, err
	}
	equity, err := roundMarkAmount(&current.equity, money.Floor)
	if err != nil {
		return MarkAssessment{}, err
	}
	maintenance, err := roundMarkAmount(&current.maintenance, money.Ceil)
	if err != nil {
		return MarkAssessment{}, err
	}
	trigger, err := p.triggerMark()
	if err != nil {
		return MarkAssessment{}, err
	}
	return MarkAssessment{p.collateral, equity, maintenance, current.triggered(), trigger}, nil
}

// Exact amounts share a denominator so the trigger does not depend on display rounding.
const markAmountDenominator = usdtUnits * int64(money.RatioOne)

type markAmounts struct{ equity, maintenance big.Int }

func (a *markAmounts) triggered() bool { return a.equity.Cmp(&a.maintenance) <= 0 }

func (p IsolatedPosition) amountsAt(mark int64) (markAmounts, error) {
	notional, err := quote(mark, p.qty, money.Ceil)
	if err != nil {
		return markAmounts{}, err
	}
	tier, err := p.schedule.tierFor(notional)
	if err != nil {
		return markAmounts{}, err
	}
	var amounts markAmounts
	var term big.Int
	amounts.equity.Mul(big.NewInt(int64(p.side)*(mark-p.entry)), big.NewInt(p.qty))
	amounts.equity.Add(&amounts.equity, term.Mul(big.NewInt(p.collateral), big.NewInt(usdtUnits)))
	amounts.equity.Mul(&amounts.equity, big.NewInt(int64(money.RatioOne)))
	amounts.maintenance.Mul(big.NewInt(mark), big.NewInt(p.qty))
	amounts.maintenance.Mul(&amounts.maintenance, big.NewInt(int64(tier.Rate)))
	amounts.maintenance.Sub(&amounts.maintenance, term.Mul(big.NewInt(tier.deduction), big.NewInt(markAmountDenominator)))
	return amounts, nil
}

func roundMarkAmount(n *big.Int, mode money.Rounding) (int64, error) {
	var rounded, remainder big.Int
	rounded.QuoRem(n, big.NewInt(markAmountDenominator), &remainder)
	if mode == money.Floor && remainder.Sign() < 0 {
		rounded.Sub(&rounded, big.NewInt(1))
	}
	if mode == money.Ceil && remainder.Sign() > 0 {
		rounded.Add(&rounded, big.NewInt(1))
	}
	if !rounded.IsInt64() {
		return 0, money.ErrOverflow
	}
	return rounded.Int64(), nil
}

// Equity minus maintenance is continuous across tiers and monotone in price.
// Find the nearest breached representable mark on the adverse side of the crossing.
func (p IsolatedPosition) triggerMark() (int64, error) {
	cap := p.schedule.tiers[len(p.schedule.tiers)-1].NotionalCap
	hi, err := money.MulDiv(cap, usdtUnits, p.qty, money.Floor)
	if errors.Is(err, money.ErrOverflow) {
		hi = math.MaxInt64
	} else if err != nil {
		return 0, err
	}
	lo := int64(1)
	lower, err := p.amountsAt(lo)
	if err != nil {
		return 0, err
	}
	upper, err := p.amountsAt(hi)
	if err != nil {
		return 0, err
	}
	lowTriggered := lower.triggered()
	if lowTriggered == upper.triggered() {
		return 0, nil
	}
	for hi-lo > 1 {
		mid := lo + (hi-lo)/2
		at, err := p.amountsAt(mid)
		if err != nil {
			return 0, err
		}
		if at.triggered() == lowTriggered {
			lo = mid
		} else {
			hi = mid
		}
	}
	if lowTriggered {
		return lo, nil
	}
	return hi, nil
}
