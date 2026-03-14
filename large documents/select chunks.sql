SELECT document_id,
       array_agg(content ORDER BY chunk_index)
FROM document_chunks
WHERE document_id IN (
    SELECT document_id
    FROM document_chunks
    ORDER BY embedding <=> (
        SELECT ('[' || string_agg(random()::text, ',') || ']')::vector
        FROM generate_series(1,1536)
    )
    LIMIT 3
)
GROUP BY document_id;