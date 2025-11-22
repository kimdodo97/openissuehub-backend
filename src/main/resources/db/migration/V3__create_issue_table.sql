-- V3__create_issues_table.sql
CREATE TABLE issues (
                        id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                        github_id BIGINT NOT NULL UNIQUE,
                        repo_full_name VARCHAR(255) NOT NULL,
                        repo_id BIGINT NOT NULL,
                        issue_number INT NOT NULL,
                        title TEXT NOT NULL,
                        body TEXT,
                        state VARCHAR(20) NOT NULL,
                        labels TEXT[],
                        language VARCHAR(50),
                        author_login VARCHAR(100) NOT NULL,
                        assignees TEXT[],
                        comment_count INT NOT NULL DEFAULT 0,
                        difficulty VARCHAR(20),
                        github_url TEXT NOT NULL,
                        github_created_at TIMESTAMP NOT NULL,
                        github_updated_at TIMESTAMP NOT NULL,
                        crawled_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                        CONSTRAINT unique_github_issue UNIQUE(repo_full_name, issue_number)
);

CREATE INDEX idx_issues_repo ON issues(repo_full_name);
CREATE INDEX idx_issues_github_id ON issues(github_id);
CREATE INDEX idx_issues_state ON issues(state);
CREATE INDEX idx_issues_created_at ON issues(github_created_at DESC);
CREATE INDEX idx_issues_labels ON issues USING GIN(labels);
CREATE INDEX idx_issues_language ON issues(language);
CREATE INDEX idx_issues_crawled_at ON issues(crawled_at DESC);

COMMENT ON TABLE issues IS 'GitHub 이슈 정보';
COMMENT ON COLUMN issues.state IS 'OPEN, CLOSED';
COMMENT ON COLUMN issues.difficulty IS 'BEGINNER, INTERMEDIATE, ADVANCED';
COMMENT ON COLUMN issues.github_id IS 'GitHub API에서 제공하는 이슈 ID';