--- finding average session count over the range- 
-- select everyone whose value is above the average
WITH session_count AS (
  SELECT
    user_id,
    COUNT(DISTINCT session_id) AS total_sessions
  FROM
    user_sessions
  GROUP BY
    user_id
),
avg_session_count AS (
  SELECT
    AVG(total_sessions) AS avg_sessions
  FROM
    session_count
)
SELECT
  sc.user_id,
  sc.total_sessions
FROM
  session_count sc
CROSS JOIN
  avg_session_count asc
WHERE
  sc.total_sessions > asc.avg_sessions
ORDER BY
   sc.total_sessions DESC,
   sc.user_id
