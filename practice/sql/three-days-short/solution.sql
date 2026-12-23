SELECT
  user_id,
  COUNT(view_id) AS total_views
FROM
  page_views
WHERE
  viewed_at >= '2025-01-01' AND
  viewed_at < '2025-12-29'
GROUP BY
  user_id
