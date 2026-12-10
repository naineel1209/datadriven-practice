SELECT
  DISTINCT
  u.user_id
FROM
  users u
INNER JOIN
  event_data ed
ON
  u.user_id = ed.user_id
AND
  ed.event_type = 'purchase'
ORDER BY
  u.user_id
