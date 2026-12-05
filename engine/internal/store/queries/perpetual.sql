-- name: InsertPerpetualMonth :one
INSERT INTO perpetual_months (id, instrument, range_from, range_to, last_sha, mark_sha, funding_sha, minute_count, funding_count)
VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9)
ON CONFLICT (id) DO NOTHING RETURNING *;

-- name: ReadPerpetualMonth :one
SELECT * FROM perpetual_months WHERE id = $1;

-- name: LatestPerpetualMonth :one
SELECT * FROM perpetual_months WHERE instrument = $1 AND range_from = $2
ORDER BY created_at DESC, id DESC LIMIT 1;

-- name: CopyPerpetualMinutes :copyfrom
INSERT INTO perpetual_minutes (month_id, open_time, available_at,
    last_o, last_h, last_l, last_c, last_volume, mark_o, mark_h, mark_l, mark_c, mark_volume)
VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13);

-- name: CopyPerpetualFundingRates :copyfrom
INSERT INTO perpetual_funding_rates (month_id, reported_at, interval_hours, rate)
VALUES ($1,$2,$3,$4);

-- name: PerpetualDailyCloses :many
-- The month is complete: the close of the minute before midnight is each UTC daily close.
SELECT (open_time + interval '1 minute')::timestamptz AS closed_at, last_c, mark_c
FROM perpetual_minutes
WHERE month_id = $1 AND (open_time AT TIME ZONE 'UTC')::time = time '23:59'
ORDER BY open_time;

-- name: PerpetualFundingRates :many
SELECT reported_at, rate FROM perpetual_funding_rates WHERE month_id = $1 ORDER BY reported_at;

-- name: InsertPerpetualFundingEvidence :one
INSERT INTO perpetual_funding_evidence (id, month_id, source_sha, settlement_count)
VALUES ($1, $2, $3, $4) ON CONFLICT (id) DO NOTHING RETURNING *;

-- name: ReadPerpetualFundingEvidence :one
SELECT * FROM perpetual_funding_evidence WHERE id = $1;

-- name: LatestPerpetualFundingEvidence :one
SELECT * FROM perpetual_funding_evidence WHERE month_id = $1 ORDER BY verified_at DESC, id DESC LIMIT 1;

-- name: CopyPerpetualFundingSettlements :copyfrom
INSERT INTO perpetual_funding_settlements (evidence_id, settled_at, rate, mark) VALUES ($1, $2, $3, $4);

-- name: PerpetualReplayMinutes :many
SELECT open_time, last_o, last_h, last_l, last_c, mark_o, mark_h, mark_l
FROM perpetual_minutes
WHERE month_id = $1 AND open_time >= sqlc.arg('start_at') AND open_time < sqlc.arg('end_at')
ORDER BY open_time;

-- name: PerpetualReplaySettlements :many
SELECT settled_at, rate, mark FROM perpetual_funding_settlements
WHERE evidence_id = $1 ORDER BY settled_at;
