-- V5__create_user_preferences_table.sql
CREATE TABLE user_preferences (
                                  user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
                                  notification_channels TEXT[] NOT NULL DEFAULT ARRAY['EMAIL'],
                                  quiet_hours_start TIME,
                                  quiet_hours_end TIME,
                                  quiet_hours_timezone VARCHAR(50) DEFAULT 'UTC',
                                  daily_notification_limit INT NOT NULL DEFAULT 50,
                                  email_verified BOOLEAN NOT NULL DEFAULT FALSE,
                                  slack_webhook_url TEXT,
                                  discord_webhook_url TEXT,
                                  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_prefs_email_verified ON user_preferences(email_verified) WHERE email_verified = TRUE;

COMMENT ON TABLE user_preferences IS '사용자별 알림 설정';
COMMENT ON COLUMN user_preferences.notification_channels IS 'EMAIL, SLACK, DISCORD, WEBPUSH';
COMMENT ON COLUMN user_preferences.quiet_hours_start IS '알림 받지 않는 시간 시작 (예: 22:00)';
COMMENT ON COLUMN user_preferences.quiet_hours_end IS '알림 받지 않는 시간 종료 (예: 08:00)';