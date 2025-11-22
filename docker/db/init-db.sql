-- PostgreSQL 확장 기능 활성화
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";    -- UUID 생성 함수
CREATE EXTENSION IF NOT EXISTS "pg_trgm";      -- 텍스트 검색 최적화

-- 초기화 완료 메시지
SELECT 'Database initialization completed!' AS status;
SELECT 'Extensions installed: uuid-ossp, pg_trgm' AS info;