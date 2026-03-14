SELECT *
FROM ai_logs
WHERE metadata ->> 'temperature' = '0.7';


/*
SELECT *
FROM ai_logs
WHERE metadata ? 'prompt_tokens';
*/
