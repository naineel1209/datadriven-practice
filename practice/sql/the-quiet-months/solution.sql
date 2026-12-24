WITH rev_met AS (
  SELECT
  user_id,
  YEAR(transaction_date) AS revenue_year,
  MONTH(transaction_date) AS revenue_month,
  SUM(total_amount) AS revenue
FROM
  transactions
GROUP BY
  user_id,
  YEAR(transaction_date),
  MONTH(transaction_date)
ORDER BY
  revenue_year,
  revenue_month
)
SELECT
  *,
  CASE 
    -- Check if (year*12 + month) is exactly 1 greater than the previous row's
    WHEN (revenue_year * 12 + revenue_month) - 
         LAG(revenue_year * 12 + revenue_month) OVER (PARTITION BY user_id ORDER BY revenue_year, revenue_month) = 1
    THEN revenue - LAG(revenue) OVER (PARTITION BY user_id ORDER BY revenue_year, revenue_month)
    ELSE revenue
  END AS revenue_change
FROM
  rev_met
