-- Serialize admission across processes, without holding the lock during inference.
-- name: LockAssistantBudget :exec
SELECT pg_advisory_xact_lock(314159, 4);

-- name: InterruptAssistantRuns :exec
UPDATE assistant_runs SET status = 'interrupted'
WHERE status = 'running' AND started_at <= $1;

-- name: ReusableAssistantRun :one
SELECT * FROM assistant_runs
WHERE coalesce(opportunity_id, 0) = @opportunity_id::bigint
    AND evidence_sha256 = @evidence_sha256 AND model = @model AND prompt_version = @prompt_version
    AND provider = @provider
    AND status IN ('running', 'succeeded')
    AND (NOT rule_draft OR status = 'running')
ORDER BY id DESC LIMIT 1;

-- name: HasLimitedAssistantRun :one
SELECT EXISTS (
    SELECT 1 FROM assistant_runs
    WHERE coalesce(opportunity_id, 0) = @opportunity_id::bigint
        AND evidence_sha256 = @evidence_sha256 AND model = @model AND prompt_version = @prompt_version
        AND provider = @provider AND status = 'output_limit'
);

-- name: CountAssistantRuns :one
SELECT count(*) FROM assistant_runs WHERE started_at >= @day_start AND started_at < @day_end;

-- name: CountProviderAssistantRuns :one
SELECT count(*) FROM assistant_runs WHERE started_at >= @day_start AND started_at < @day_end AND provider = @provider;

-- name: ReserveAssistantRun :one
INSERT INTO assistant_runs (opportunity_id, report_ids, evidence_sha256, model, prompt_version, started_at, rule_draft, shadow_hour_id, provider)
VALUES (nullif(@opportunity_id::bigint, 0), sqlc.narg(report_ids)::text[], @evidence_sha256, @model, @prompt_version, @started_at,
    @rule_draft, nullif(@shadow_hour_id::bigint, 0), @provider) RETURNING id;

-- name: FinishAssistantRun :execrows
UPDATE assistant_runs SET status = $2, focus = $3, input_tokens = $4, output_tokens = $5, latency_ms = $6, analysis_json = $7
WHERE id = $1 AND status = 'running';
