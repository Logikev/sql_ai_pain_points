INSERT INTO documents (content, embedding)
VALUES ('PostgreSQL supports vector search', '[0.0123,0.9876,0.4567]');

SELECT id, content
FROM documents
ORDER BY embedding <=> '[0.01, 0.98, 0.45]'
LIMIT 5;
