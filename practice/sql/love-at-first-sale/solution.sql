WITH enriched_transactions AS (
  SELECT
    *,
    RANK() OVER (PARTITION BY user_id ORDER BY transaction_id) AS rn
  FROM
    transactions
),
fp_txn AS (
  SELECT
    *
  FROM
    enriched_transactions 
  WHERE
    rn = 1
)
SELECT
  p.category,
  SUM(ft.total_amount)
FROM
  fp_txn ft
INNER JOIN
  products p
ON
  ft.product_id = p.product_id
GROUP BY
  p.category
