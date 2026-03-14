CREATE INDEX ON documents
USING hnsw (embedding vector_cosine_ops);
