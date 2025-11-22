-- V2__create_repository_subscriptions_table.sql
CREATE TABLE repository_subscriptions (
                                          id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                                          user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
                                          repo_full_name VARCHAR(255) NOT NULL,
                                          repo_id BIGINT NOT NULL,
                                          priority INT NOT NULL DEFAULT 5 CHECK (priority BETWEEN 1 AND 10),
                                          filter_labels TEXT[],
                                          filter_exclude_labels TEXT[],
                                          filter_languages TEXT[],
                                          filter_keywords TEXT[],
                                          filter_min_stars INT,
                                          active BOOLEAN NOT NULL DEFAULT TRUE,
                                          last_crawled_at TIMESTAMP,
                                          created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                          CONSTRAINT unique_user_repo UNIQUE(user_id, repo_full_name)
);

CREATE INDEX idx_subs_user_id ON repository_subscriptions(user_id);
CREATE INDEX idx_subs_repo_name ON repository_subscriptions(repo_full_name);
CREATE INDEX idx_subs_active ON repository_subscriptions(active) WHERE active = TRUE;
CREATE INDEX idx_subs_priority ON repository_subscriptions(priority DESC);
CREATE INDEX idx_subs_last_crawled ON repository_subscriptions(last_crawled_at NULLS FIRST);
CREATE INDEX idx_subs_filter_labels ON repository_subscriptions USING GIN(filter_labels);
CREATE INDEX idx_subs_filter_languages ON repository_subscriptions USING GIN(filter_languages);

COMMENT ON TABLE repository_subscriptions IS '사용자의 저장소 구독 정보';
COMMENT ON COLUMN repository_subscriptions.priority IS '크롤링 우선순위: 1(낮음) ~ 10(높음)';
COMMENT ON COLUMN repository_subscriptions.filter_labels IS '포함할 라벨 (예: good first issue, bug)';
COMMENT ON COLUMN repository_subscriptions.filter_exclude_labels IS '제외할 라벨 (예: wontfix)';