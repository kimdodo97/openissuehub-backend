-- V4__create_notification_history_table.sql
CREATE TABLE notification_history (
                                      id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                                      user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
                                      issue_id UUID NOT NULL REFERENCES issues(id) ON DELETE CASCADE,
                                      subscription_id UUID NOT NULL REFERENCES repository_subscriptions(id) ON DELETE CASCADE,
                                      channel VARCHAR(20) NOT NULL,
                                      status VARCHAR(20) NOT NULL,
                                      match_reason TEXT,
                                      sent_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                      read_at TIMESTAMP,
                                      error_message TEXT,
                                      retry_count INT NOT NULL DEFAULT 0,
                                      CONSTRAINT unique_user_issue_notification UNIQUE(user_id, issue_id)
);

CREATE INDEX idx_notif_user_id ON notification_history(user_id);
CREATE INDEX idx_notif_issue_id ON notification_history(issue_id);
CREATE INDEX idx_notif_sent_at ON notification_history(sent_at DESC);
CREATE INDEX idx_notif_status ON notification_history(status);
CREATE INDEX idx_notif_channel ON notification_history(channel);
CREATE INDEX idx_notif_read_at ON notification_history(read_at NULLS FIRST);

COMMENT ON TABLE notification_history IS '알림 발송 이력';
COMMENT ON COLUMN notification_history.channel IS 'EMAIL, SLACK, DISCORD, WEBPUSH';
COMMENT ON COLUMN notification_history.status IS 'PENDING, SENT, FAILED, READ';
COMMENT ON COLUMN notification_history.match_reason IS '매칭된 이유 설명';