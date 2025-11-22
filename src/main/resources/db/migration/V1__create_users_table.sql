-- V1__create_users_table.sql
CREATE TABLE users (
                       id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                       email VARCHAR(255) NOT NULL UNIQUE,
                       username VARCHAR(100) NOT NULL,
                       github_id VARCHAR(100) UNIQUE,
                       github_username VARCHAR(100),
                       avatar_url VARCHAR(500),
                       plan VARCHAR(20) NOT NULL DEFAULT 'FREE',
                       active BOOLEAN NOT NULL DEFAULT TRUE,
                       created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                       updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_github_id ON users(github_id);
CREATE INDEX idx_users_active ON users(active) WHERE active = TRUE;

COMMENT ON TABLE users IS '사용자 정보';
COMMENT ON COLUMN users.plan IS 'FREE, PRO, ENTERPRISE';
COMMENT ON COLUMN users.github_id IS 'GitHub OAuth ID';