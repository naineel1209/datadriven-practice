WITH filtered_servers AS (
  SELECT
    *
  FROM
    server_logs
  WHERE
    log_level = 'ERROR'
)
SELECT
  server_name,
  COUNT(*) AS error_count
FROM
  filtered_servers
GROUP BY
  server_name
ORDER BY
  error_count DESC,
  server_name ASC
LIMIT 1
