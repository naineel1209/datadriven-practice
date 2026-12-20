WITH active_users AS (
  SELECT
    u.user_id AS user_id,
    u.signup_date AS signup_date
  FROM
    users u
  WHERE
    u.user_id IN (
    SELECT
      DISTINCT user_id
    FROM
      user_sessions
  )
),
target_users AS (
    SELECT user_id
    FROM active_users
    WHERE signup_date = (SELECT MIN(signup_date) FROM active_users)
       OR signup_date = (SELECT MAX(signup_date) FROM active_users)
)
SELECT
  us.*
FROM
  user_sessions us
JOIN target_users t ON us.user_id = t.user_id
JOIN users u ON us.user_id = u.user_id
ORDER BY
  session_start
