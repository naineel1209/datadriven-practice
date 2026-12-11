SELECT
  -- count of unqiue combination of svc_name and version
  strftime('%Y-%m', deploy_at) AS month,
  COUNT(DISTINCT CONCAT(svc_name, '', version)) AS unique_deployments
FROM
  deploy_logs
GROUP BY
  strftime('%Y-%m', deploy_at)
