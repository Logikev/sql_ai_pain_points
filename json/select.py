import pandas as pd
import psycopg2

conn = psycopg2.connect("dbname=mydb user=postgres")

df = pd.read_sql("""
SELECT user_id,
       COUNT(*) AS total_events,
       SUM(amount) AS total_spend
FROM events
GROUP BY user_id
""", conn)
