-- +goose Up
-- Keep the existing audit and cache identities for OpenAI and AvalAI.
ALTER TABLE assistant_runs DROP CONSTRAINT assistant_runs_provider_check,
    ADD CONSTRAINT assistant_runs_provider_check CHECK (length(provider) BETWEEN 1 AND 64);
CREATE INDEX assistant_runs_connection_budget ON assistant_runs (provider, started_at);

-- +goose Down
DROP INDEX assistant_runs_connection_budget;
-- Refuse the rollback if it would make recorded connection IDs invalid.
ALTER TABLE assistant_runs DROP CONSTRAINT assistant_runs_provider_check,
    ADD CONSTRAINT assistant_runs_provider_check CHECK (provider IN ('openai', 'avalai'));
