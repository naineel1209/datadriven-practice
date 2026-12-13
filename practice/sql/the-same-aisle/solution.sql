WITH electronic_transactions AS (
  SELECT
    user_id
  FROM
    transactions
  WHERE
    product_id IN (
      SELECT
        product_id
      FROM
        products
      WHERE
        LOWER(category )= 'electronics'
    )
)
SELECT
  user_id,
  COUNT(*) AS purchase_count
FROM
  electronic_transactions
GROUP BY
  user_id
ORDER BY
  purchase_count DESC
