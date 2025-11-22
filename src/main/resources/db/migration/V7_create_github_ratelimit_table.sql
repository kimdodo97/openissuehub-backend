-- V7__create_github_rate_limits_table.sql
CREATE TABLE github_rate_limits (
                                    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                                    api_type VARCHAR(50) NOT NULL,
                                    limit_total INT NOT NULL,
                                    limit_remaining INT NOT NULL,
                                    limit_reset_at TIMESTAMP NOT NULL,
                                    checked_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_rate_limits_api_type ON github_rate_limits(api_type);
CREATE INDEX idx_rate_limits_reset_at ON github_rate_limits(limit_reset_at);
CREATE INDEX idx_rate_limits_checked_at ON github_rate_limits(checked_at DESC);

COMMENT ON TABLE github_rate_limits IS 'GitHub API Rate Limit 추적';
COMMENT ON COLUMN github_rate_limits.api_type IS 'CORE, SEARCH, GRAPHQL';