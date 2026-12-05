-- +goose Up
CREATE TABLE perpetual_months (
    id            text        PRIMARY KEY,
    instrument    text        NOT NULL,
    range_from    timestamptz NOT NULL,
    range_to      timestamptz NOT NULL CHECK (range_to > range_from),
    last_sha      text        NOT NULL,
    mark_sha      text        NOT NULL,
    funding_sha   text        NOT NULL,
    minute_count  integer     NOT NULL CHECK (minute_count > 0),
    funding_count integer     NOT NULL CHECK (funding_count > 0),
    created_at    timestamptz NOT NULL DEFAULT clock_timestamp()
);
CREATE INDEX perpetual_months_by_range ON perpetual_months (instrument, range_from, created_at DESC, id DESC);

-- Prices and quantities use scale 8. Close time is one minute after open.
CREATE TABLE perpetual_minutes (
    month_id     text        NOT NULL REFERENCES perpetual_months,
    open_time    timestamptz NOT NULL,
    available_at timestamptz NOT NULL CHECK (available_at >= open_time + interval '1 minute'),
    last_o       bigint      NOT NULL,
    last_h       bigint      NOT NULL,
    last_l       bigint      NOT NULL,
    last_c       bigint      NOT NULL,
    last_volume  bigint      NOT NULL,
    mark_o       bigint      NOT NULL,
    mark_h       bigint      NOT NULL,
    mark_l       bigint      NOT NULL,
    mark_c       bigint      NOT NULL,
    mark_volume  bigint      NOT NULL,
    PRIMARY KEY (month_id, open_time)
);

CREATE TABLE perpetual_funding_rates (
    month_id       text        NOT NULL REFERENCES perpetual_months,
    reported_at    timestamptz NOT NULL,
    interval_hours integer     NOT NULL CHECK (interval_hours IN (1, 4, 8)),
    rate           bigint      NOT NULL CHECK (rate > -100000000 AND rate < 100000000),
    PRIMARY KEY (month_id, reported_at)
);

-- +goose Down
DROP TABLE perpetual_funding_rates;
DROP TABLE perpetual_minutes;
DROP TABLE perpetual_months;
