SELECT
    user_id,
    event_time,
    event_type,
    amount,

    COUNT(*) OVER (PARTITION BY user_id) AS total_events,

    COUNT(*) FILTER (WHERE event_type='purchase')
        OVER (PARTITION BY user_id) AS purchases,

    SUM(amount) OVER (
        PARTITION BY user_id
        ORDER BY event_time
        ROWS BETWEEN 30 PRECEDING AND CURRENT ROW
    ) AS rolling_spend

FROM events
ORDER BY user_id, event_time;