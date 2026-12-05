-- +goose Up
CREATE TABLE perpetual_funding_evidence (
    id              text        PRIMARY KEY,
    month_id        text        NOT NULL REFERENCES perpetual_months,
    source_sha      text        NOT NULL,
    settlement_count integer    NOT NULL CHECK (settlement_count BETWEEN 1 AND 744),
    verified_at     timestamptz NOT NULL DEFAULT clock_timestamp()
);
CREATE INDEX perpetual_funding_evidence_by_month ON perpetual_funding_evidence (month_id, verified_at DESC, id DESC);

-- Rates and settlement marks use scale 8. The source timestamp is preserved.
CREATE TABLE perpetual_funding_settlements (
    evidence_id text        NOT NULL REFERENCES perpetual_funding_evidence,
    settled_at  timestamptz NOT NULL,
    rate        bigint      NOT NULL CHECK (rate > -100000000 AND rate < 100000000),
    mark        bigint      NOT NULL CHECK (mark > 0),
    PRIMARY KEY (evidence_id, settled_at)
);

-- +goose Down
DROP TABLE perpetual_funding_settlements;
DROP TABLE perpetual_funding_evidence;
