-- V6__create_crawl_jobs_table.sql
CREATE TABLE crawl_jobs (
                            id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                            subscription_id UUID NOT NULL REFERENCES repository_subscriptions(id) ON DELETE CASCADE,
                            repo_full_name VARCHAR(255) NOT NULL,
                            status VARCHAR(20) NOT NULL,
                            scheduled_at TIMESTAMP NOT NULL,
                            started_at TIMESTAMP,
                            completed_at TIMESTAMP,
                            issues_found INT,
                            error_message TEXT,
                            retry_count INT NOT NULL DEFAULT 0,
                            created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_crawl_jobs_status ON crawl_jobs(status);
CREATE INDEX idx_crawl_jobs_scheduled ON crawl_jobs(scheduled_at);
CREATE INDEX idx_crawl_jobs_subscription ON crawl_jobs(subscription_id);
CREATE INDEX idx_crawl_jobs_repo ON crawl_jobs(repo_full_name);

COMMENT ON TABLE crawl_jobs IS '크롤링 작업 스케줄 및 이력';
COMMENT ON COLUMN crawl_jobs.status IS 'PENDING, RUNNING, COMPLETED, FAILED, RATE_LIMITED';