--CREATE INDEX idx_tsv ON documents USING GIN(tsv);

SELECT id, content
FROM documents
WHERE tsv @@ plainto_tsquery('english', 'vector database');
