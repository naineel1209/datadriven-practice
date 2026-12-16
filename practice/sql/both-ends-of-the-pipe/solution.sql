SELECT
  LOWER(author) AS author,
  COUNT (DISTINCT CASE WHEN LOWER(env_name) IN ('dev', 'staging', 'production') THEN LOWER(env_name) ELSE NULL END) AS env_count
FROM
  deploy_logs
GROUP BY
  LOWER(author)
HAVING
  COUNT (DISTINCT CASE WHEN LOWER(env_name) IN ('dev', 'staging', 'production') THEN LOWER(env_name) ELSE NULL END) >= 2
ORDER BY
  author
