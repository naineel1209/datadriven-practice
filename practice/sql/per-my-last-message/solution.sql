WITH replies AS (
  SELECT
    *
  FROM
    chat_msgs
  WHERE
    reply_to IS NOT NULL
)
-- set logic - UNION - removes duplicates on its own - but how to get a single pair
SELECT
  -- distinct ensures - user_a message to user_b only once
  DISTINCT sender_id AS user_a,
  reply_to AS user_b
FROM
  replies
UNION -- union removes all the unnecessary duplicates on its own
SELECT
  -- distinct ensures - user_b message to user_a only once - 
  DISTINCT
    reply_to AS user_a,
    sender_id AS user_b
FROM
  replies
