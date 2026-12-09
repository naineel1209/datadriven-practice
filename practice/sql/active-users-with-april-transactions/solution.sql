SELECT
  COUNT(DISTINCT u.user_id) AS active_users_with_transactions
FROM
  users u
JOIN
  transactions t
ON
  u.account_status= 'active'
AND
  u.user_id = t.user_id
WHERE
  YEAR(t.transaction_date) = '2026'
AND
  MONTH(t.transaction_date) = '4'
