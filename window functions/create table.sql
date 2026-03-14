CREATE TABLE events (
    id SERIAL PRIMARY KEY,
    user_id INT,
    event_type TEXT,
    amount NUMERIC(10,2),
    event_time TIMESTAMP
);