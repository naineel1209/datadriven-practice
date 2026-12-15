SELECT
  u.user_id,
  COALESCE(COUNT(DISTINCT ed.event_type), 0) AS event_type_count
FROM
  users u
LEFT JOIN
  event_data ed
ON
  u.user_id = ed.user_id
GROUP BY
  u.user_id
