// Package perp models linear USDT-settled perpetuals independently of spot balances.
package perp

import (
	"errors"

	"tradinglab/engine/internal/instrument"
	"tradinglab/engine/internal/money"
)

var ErrInput = errors.New("invalid perpetual scenario")

type Side int

const (
	Long  Side = 1
	Short Side = -1
)

// Scenario is a what-if on filled prices. Amounts and base quantity use scale 8.
// Funding is the signed total cash flow. Positive means received by this position.
type Scenario struct {
	Side                      Side
	Entry, Exit, Qty, Account int64
	Leverage                  int32
	Fee                       money.Ratio
	Funding                   int64
}

type Result struct {
	Notional, InitialMargin  int64
	Gross, Fees, Net         int64
	MarginROI, AccountReturn money.Ratio
}

func Calculate(s Scenario) (Result, error) {
	if (s.Side != Long && s.Side != Short) || s.Entry <= 0 || s.Exit <= 0 ||
		s.Qty <= 0 || s.Account <= 0 || s.Leverage <= 0 || s.Fee < 0 || s.Fee >= money.RatioOne {
		return Result{}, ErrInput
	}
	entry, err := quote(s.Entry, s.Qty, money.Ceil)
	if err != nil {
		return Result{}, err
	}
	exit, err := quote(s.Exit, s.Qty, money.Ceil)
	if err != nil {
		return Result{}, err
	}
	r := Result{Notional: entry}
	r.InitialMargin, err = money.MulDiv(entry, 1, int64(s.Leverage), money.Ceil)
	if err != nil {
		return Result{}, err
	}
	entryFee, err := s.Fee.Apply(entry, money.Ceil)
	if err != nil {
		return Result{}, err
	}
	if r.InitialMargin > s.Account || entryFee > s.Account-r.InitialMargin {
		return Result{}, errors.Join(ErrInput, errors.New("account equity must cover initial margin and entry fee"))
	}
	exitFee, err := s.Fee.Apply(exit, money.Ceil)
	if err != nil {
		return Result{}, err
	}
	r.Fees, err = money.AddInt64(entryFee, exitFee)
	if err != nil {
		return Result{}, err
	}
	// Compute from the price difference once, so reversing side reverses gross P&L.
	r.Gross, err = quote(int64(s.Side)*(s.Exit-s.Entry), s.Qty, money.HalfEven)
	if err != nil {
		return Result{}, err
	}
	r.Net, err = money.SubInt64(r.Gross, r.Fees)
	if err != nil {
		return Result{}, err
	}
	r.Net, err = money.AddInt64(r.Net, s.Funding)
	if err != nil {
		return Result{}, err
	}
	roi, err := money.MulDiv(r.Net, int64(money.RatioOne), r.InitialMargin, money.HalfEven)
	if err != nil {
		return Result{}, err
	}
	accountReturn, err := money.MulDiv(r.Net, int64(money.RatioOne), s.Account, money.HalfEven)
	if err != nil {
		return Result{}, err
	}
	r.MarginROI, r.AccountReturn = money.Ratio(roi), money.Ratio(accountReturn)
	return r, nil
}

func quote(price, qty int64, mode money.Rounding) (int64, error) {
	return money.MulScaled(price, instrument.Scale, qty, instrument.Scale, instrument.Scale, mode)
}
