package perp

import (
	"errors"
	"fmt"
	"math/big"
	"time"

	"tradinglab/engine/internal/money"
)

const ReplayPolicy = "binance-usdm-isolated-minute/v1"

var ErrReplayCoverage = errors.New("perpetual replay: incomplete minute or funding coverage")

type StopBasis int

const (
	LastStop StopBasis = 1
	MarkStop StopBasis = 2
)

type ReplaySpec struct {
	Position    Scenario
	From, Until time.Time
	Stop        int64
	Basis       StopBasis
	ReduceAt    time.Time
	ReduceQty   int64
}

type ReplayMinute struct {
	At                                     time.Time
	LastOpen, LastHigh, LastLow, LastClose int64
	MarkOpen, MarkHigh, MarkLow            int64
}

type Settlement struct {
	At         time.Time
	Mark, Rate int64 // rate scale 8, positive means longs pay shorts
}

type ReplayEvent struct {
	At                                       time.Time
	Kind                                     string
	Qty, Price, Gross, Fee, Funding, Deficit int64
	StopAlsoTouched                          bool
}

type ReplayResult struct {
	EntryNotional, InitialMargin, FinalBalance int64
	Gross, Fees, Funding, Deficit              int64
	Events                                     []ReplayEvent
}

// Replay closes at the final Last close if no exit has closed the position.
// Within each minute, use opening prices, scheduled reductions, known funding,
// then adverse extremes. Mark-based exits use Last for simulated fills.
func Replay(s ReplaySpec, schedule MarginSchedule, minutes []ReplayMinute, settlements []Settlement) (ReplayResult, error) {
	if !s.From.Before(s.Until) || s.From.Before(schedule.From()) || s.Until.After(schedule.Until()) ||
		!s.From.Equal(s.From.Truncate(time.Minute)) || !s.Until.Equal(s.Until.Truncate(time.Minute)) ||
		(s.Basis != LastStop && s.Basis != MarkStop) || s.Stop <= 0 ||
		(s.ReduceAt.IsZero() != (s.ReduceQty == 0)) ||
		(!s.ReduceAt.IsZero() && (!s.ReduceAt.After(s.From) || !s.ReduceAt.Before(s.Until) ||
			!s.ReduceAt.Equal(s.ReduceAt.Truncate(time.Minute)) || s.ReduceQty <= 0 || s.ReduceQty >= s.Position.Qty)) {
		return ReplayResult{}, ErrInput
	}
	if err := validateReplayCoverage(s, minutes, settlements); err != nil {
		return ReplayResult{}, err
	}
	s.Position.Entry = minutes[0].LastOpen
	p, err := OpenIsolatedPosition(s.Position, schedule)
	if err != nil {
		return ReplayResult{}, err
	}
	firstPrice := minutes[0].LastOpen
	if s.Basis == MarkStop {
		firstPrice = minutes[0].MarkOpen
	}
	if breached(p.side, firstPrice, s.Stop) {
		return ReplayResult{}, fmt.Errorf("%w: stop must be on the adverse side of the opening price", ErrInput)
	}
	terms, err := s.Position.opening()
	if err != nil {
		return ReplayResult{}, err
	}
	r := ReplayResult{
		EntryNotional: terms.notional, InitialMargin: terms.margin,
		FinalBalance: p.FreeAfterOpen(), Fees: terms.fee,
		Events: []ReplayEvent{{At: s.From, Kind: "entry", Qty: p.qty, Price: p.entry, Fee: terms.fee}},
	}
	exit := func(at time.Time, kind string, qty, price int64, both bool) error {
		event, release, err := p.reduce(qty, price, s.Position.Fee)
		if err != nil {
			return err
		}
		event.At, event.Kind, event.StopAlsoTouched = at, kind, both
		r.Events = append(r.Events, event)
		r.Deficit = event.Deficit // only a final exit can leave a deficit
		for _, add := range []struct {
			total  *int64
			change int64
		}{
			{&r.FinalBalance, release}, {&r.Gross, event.Gross}, {&r.Fees, event.Fee},
		} {
			*add.total, err = money.AddInt64(*add.total, add.change)
			if err != nil {
				return err
			}
		}
		return nil
	}

	nextFunding := 0
	for i, bar := range minutes {
		stopOpen, stopExtreme := bar.LastOpen, adverse(p.side, bar.LastLow, bar.LastHigh)
		markExtreme := adverse(p.side, bar.MarkLow, bar.MarkHigh)
		lastExtreme := adverse(p.side, bar.LastLow, bar.LastHigh)
		if s.Basis == MarkStop {
			stopOpen, stopExtreme = bar.MarkOpen, markExtreme
		}
		atOpen, err := p.amountsAt(bar.MarkOpen)
		if err != nil {
			return ReplayResult{}, err
		}
		switch {
		case atOpen.triggered():
			err = exit(bar.At, "liquidation", p.qty, bar.LastOpen, breached(p.side, stopOpen, s.Stop))
		case breached(p.side, stopOpen, s.Stop):
			err = exit(bar.At, "stop", p.qty, bar.LastOpen, false)
		case bar.At.Equal(s.ReduceAt):
			err = exit(bar.At, "reduction", s.ReduceQty, bar.LastOpen, false)
		}
		if err != nil || p.qty == 0 {
			return r, err
		}
		end := bar.At.Add(time.Minute)
		for nextFunding < len(settlements) && settlements[nextFunding].At.Before(end) {
			f := settlements[nextFunding]
			nextFunding++
			if !f.At.After(s.From) {
				continue
			}
			amount, err := p.fundingAmount(f)
			if err != nil {
				return ReplayResult{}, err
			}
			p, err = p.WithFunding(amount)
			if err != nil {
				return ReplayResult{}, err
			}
			r.Funding, err = money.AddInt64(r.Funding, amount)
			if err != nil {
				return ReplayResult{}, err
			}
			r.Events = append(r.Events, ReplayEvent{At: f.At, Kind: "funding", Qty: p.qty, Price: f.Mark, Funding: amount})
			atSettlement, err := p.amountsAt(f.Mark)
			if err != nil {
				return ReplayResult{}, err
			}
			if atSettlement.triggered() {
				err = exit(f.At, "liquidation", p.qty, lastExtreme, breached(p.side, stopExtreme, s.Stop))
				return r, err
			}
		}
		atExtreme, err := p.amountsAt(markExtreme)
		if err != nil {
			return ReplayResult{}, err
		}
		stop := breached(p.side, stopExtreme, s.Stop)
		switch {
		case atExtreme.triggered():
			err = exit(end, "liquidation", p.qty, lastExtreme, stop)
		case stop:
			fill := s.Stop
			if s.Basis == MarkStop {
				fill = lastExtreme
			}
			err = exit(end, "stop", p.qty, fill, false)
		case i == len(minutes)-1:
			err = exit(end, "horizon", p.qty, bar.LastClose, false)
		}
		if err != nil || p.qty == 0 {
			return r, err
		}
	}
	return r, nil
}

func validateReplayCoverage(s ReplaySpec, bars []ReplayMinute, settlements []Settlement) error {
	if len(bars) == 0 || len(bars) != int(s.Until.Sub(s.From)/time.Minute) {
		return ErrReplayCoverage
	}
	for i, bar := range bars {
		if !bar.At.Equal(s.From.Add(time.Duration(i)*time.Minute)) ||
			bar.LastLow <= 0 || bar.LastOpen < bar.LastLow || bar.LastOpen > bar.LastHigh ||
			bar.LastClose < bar.LastLow || bar.LastClose > bar.LastHigh ||
			bar.MarkLow <= 0 || bar.MarkOpen < bar.MarkLow || bar.MarkOpen > bar.MarkHigh {
			return ErrReplayCoverage
		}
	}
	for i, f := range settlements {
		if f.At.Before(s.From) || !f.At.Before(s.Until) || f.Mark <= 0 ||
			f.Rate <= -usdtUnits || f.Rate >= usdtUnits || (i > 0 && !f.At.After(settlements[i-1].At)) {
			return ErrReplayCoverage
		}
	}
	return nil
}

func adverse(side Side, low, high int64) int64 {
	if side == Long {
		return low
	}
	return high
}

func breached(side Side, price, stop int64) bool {
	return int64(side)*(price-stop) <= 0
}

func (p IsolatedPosition) fundingAmount(f Settlement) (int64, error) {
	var n big.Int
	n.Mul(big.NewInt(f.Mark), big.NewInt(p.qty))
	n.Mul(&n, big.NewInt(-int64(p.side)*f.Rate))
	// Round a signed cash flow toward negative infinity at 8 decimals.
	n.Div(&n, big.NewInt(usdtUnits*usdtUnits))
	if !n.IsInt64() {
		return 0, money.ErrOverflow
	}
	return n.Int64(), nil
}

func (p *IsolatedPosition) reduce(qty, price int64, rate money.Ratio) (ReplayEvent, int64, error) {
	if qty <= 0 || qty > p.qty || price <= 0 {
		return ReplayEvent{}, 0, ErrInput
	}
	notional, err := quote(price, qty, money.Ceil)
	if err != nil {
		return ReplayEvent{}, 0, err
	}
	fee, err := rate.Apply(notional, money.Ceil)
	if err != nil {
		return ReplayEvent{}, 0, err
	}
	gross, err := quote(int64(p.side)*(price-p.entry), qty, money.HalfEven)
	if err != nil {
		return ReplayEvent{}, 0, err
	}
	allocated, err := money.MulDiv(p.collateral, qty, p.qty, money.Floor)
	if err != nil {
		return ReplayEvent{}, 0, err
	}
	release, err := money.AddInt64(allocated, gross)
	if err != nil {
		return ReplayEvent{}, 0, err
	}
	release, err = money.SubInt64(release, fee)
	if err != nil {
		return ReplayEvent{}, 0, err
	}
	e := ReplayEvent{Qty: qty, Price: price, Gross: gross, Fee: fee}
	if release < 0 {
		if qty < p.qty {
			return ReplayEvent{}, 0, fmt.Errorf("%w: reduction costs exceed released isolated equity", ErrInput)
		}
		e.Deficit, err = money.SubInt64(0, release)
		if err != nil {
			return ReplayEvent{}, 0, err
		}
		release = 0
	}
	p.qty -= qty
	p.collateral -= allocated
	return e, release, nil
}
