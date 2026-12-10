WITH qualifying_order AS(
  SELECT
    *
  FROM
    orders
  WHERE
    region IS NOT NULL
  AND
   LOWER(status) IN ('shipped', 'completed')
  AND
   profit > 1200
)
SELECT
  DISTINCT region
FROM
  qualifying_order
