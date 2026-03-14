SELECT id,
       content,
       1 - (embedding <=> '[0.01, 0.98, 0.45]') AS similarity
FROM documents
WHERE 1 - (embedding <=> '[0.01, 0.98, 0.45]') > 0.80
ORDER BY embedding <=> '[0.01, 0.98, 0.45]'
