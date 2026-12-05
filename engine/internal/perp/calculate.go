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

type openingTerms struct {
	notional, margin, fee int64
}

func (s Scenario) opening() (openingTerms, error) {
	if (s.Side != Long && s.Side != Short) || s.Entry <= 0 ||
		s.Qty <= 0 || s.Account <= 0 || s.Leverage <= 0 || s.Fee < 0 || s.Fee >= money.RatioOne {
		return openingTerms{}, ErrInput
	}
	entry, err := quote(s.Entry, s.Qty, money.Ceil)
	if err != nil {
		return openingTerms{}, err
	}
	margin, err := money.MulDiv(entry, 1, int64(s.Leverage), money.Ceil)
	if err != nil {
		return openingTerms{}, err
	}
	fee, err := s.Fee.Apply(entry, money.Ceil)
	if err != nil {
		return openingTerms{}, err
	}
	if margin > s.Account || fee > s.Account-margin {
		return openingTerms{}, errors.Join(ErrInput, errors.New("account equity must cover initial margin and entry fee"))
	}
	return openingTerms{entry, margin, fee}, nil
}

func Calculate(s Scenario) (Result, error) {
	if s.Exit <= 0 {
		return Result{}, ErrInput
	}
	terms, err := s.opening()
	if err != nil {
		return Result{}, err
	}
	gross, exitFee, err := closingLeg(s.Side, s.Entry, s.Exit, s.Qty, s.Fee)
	if err != nil {
		return Result{}, err
	}
	r := Result{Notional: terms.notional, InitialMargin: terms.margin, Gross: gross}
	r.Fees, err = money.AddInt64(terms.fee, exitFee)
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

func closingLeg(side Side, entry, exit, qty int64, rate money.Ratio) (gross, fee int64, err error) {
	notional, err := quote(exit, qty, money.Ceil)
	if err != nil {
		return 0, 0, err
	}
	fee, err = rate.Apply(notional, money.Ceil)
	if err != nil {
		return 0, 0, err
	}
	// Compute from the price difference once, so reversing side reverses gross P&L.
	gross, err = quote(int64(side)*(exit-entry), qty, money.HalfEven)
	return gross, fee, err
}
