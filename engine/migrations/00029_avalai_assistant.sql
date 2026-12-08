-- +goose Up
-- Existing requests belong to the original OpenAI integration.
ALTER TABLE assistant_runs
    ADD COLUMN provider text NOT NULL DEFAULT 'openai' CHECK (provider IN ('openai', 'avalai')),
    ADD COLUMN analysis_json text NOT NULL DEFAULT '',
    DROP CONSTRAINT assistant_runs_status_check,
    ADD CONSTRAINT assistant_runs_status_check CHECK (status IN
        ('running', 'succeeded', 'invalid_output', 'provider_error', 'timed_out', 'canceled', 'interrupted', 'output_limit'));

-- +goose Down
UPDATE assistant_runs SET status = 'invalid_output' WHERE status = 'output_limit';
ALTER TABLE assistant_runs
    DROP CONSTRAINT assistant_runs_status_check,
    ADD CONSTRAINT assistant_runs_status_check CHECK (status IN
        ('running', 'succeeded', 'invalid_output', 'provider_error', 'timed_out', 'canceled', 'interrupted'));
ALTER TABLE assistant_runs DROP COLUMN analysis_json, DROP COLUMN provider;
