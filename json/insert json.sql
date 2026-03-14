INSERT INTO ai_logs (model_name, latency_ms, metadata)
VALUES (
    'gpt-4',
    120,
    '{
        "temperature": 0.7,
        "prompt_tokens": 250,
        "response_tokens": 120,
        "user_id": 42
    }'::jsonb
);
