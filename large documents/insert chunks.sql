INSERT INTO document_chunks (document_id, chunk_index, content, embedding)
SELECT
    d,
    c,
    'Sample text for document ' || d || ' chunk ' || c,
    (
        SELECT ('[' || string_agg(random()::text, ',') || ']')::vector
        FROM generate_series(1,1536)
    )
FROM generate_series(1,3) d
CROSS JOIN generate_series(1,1536) c;
