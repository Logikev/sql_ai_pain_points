CREATE TABLE ai_logs (
    id SERIAL PRIMARY KEY,
    model_name TEXT,
    latency_ms INT,
    created_at TIMESTAMP DEFAULT NOW(),
    metadata JSONB
);

CREATE INDEX idx_metadata
ON ai_logs
USING GIN (metadata);
