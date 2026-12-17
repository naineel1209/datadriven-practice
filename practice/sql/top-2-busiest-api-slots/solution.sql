-- strictly error messages
WITH error_calls AS (
  SELECT
    *,
    CASE WHEN
      HOUR(call_time) < 12 THEN 'Morning'
    WHEN
      HOUR(call_time) >= 12 and HOUR(call_time) <= 15 THEN 'Early Afternoon'
    WHEN
      HOUR(call_time) > 15 THEN 'Late Afternoon'
    END AS time_segment
  FROM
    api_calls
  WHERE
    err_msg IS NOT NULL
),
-- 
slots AS (
SELECT
   status,
   time_segment,
   COUNT(call_id) AS call_count,
    COUNT(call_id) * 1.0 / CASE
          WHEN time_segment = 'Morning' THEN 12
          WHEN time_segment = 'Early Afternoon' THEN 4
          ELSE 8
          END AS failures_per_hour
 FROM
  error_calls
GROUP BY
  status,
  time_segment
),
ranked_slots AS (
SELECT
  status,
  time_segment,
  call_count,
  failures_per_hour,
    DENSE_RANK() OVER (ORDER BY failures_per_hour DESC) AS rnk
FROM
  slots
)
SELECT
    status,
  time_segment,
  call_count,
  failures_per_hour
FROM
  ranked_slots
WHERE
  rnk <= 4
ORDER BY
  failures_per_hour DESC,
  status ASC,
  time_segment ASC;
