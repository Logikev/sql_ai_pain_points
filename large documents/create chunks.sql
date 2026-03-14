CREATE TABLE document_chunks (
    id SERIAL PRIMARY KEY,
    document_id INT,
    chunk_index INT,
    content TEXT,
    embedding VECTOR(1536)
);
