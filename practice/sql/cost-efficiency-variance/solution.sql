WITH clean_amount AS (
  SELECT
    region,
    bill_date,
    CAST(amount AS INT) AS clean_amt
  FROM cloud_costs
),
region_services AS (
  SELECT
    region,
    COUNT(DISTINCT svc_name) AS cnt
  FROM cloud_costs
  GROUP BY region
),
line_dcr AS (
  SELECT
    STRFTIME('%Y-%m', ca.bill_date) AS ym,
    (ca.clean_amt * 1.0 / rs.cnt) AS dcr
  FROM clean_amount ca
  INNER JOIN region_services rs
    ON ca.region = rs.region
),
monthly_mean AS (
  SELECT
    ym,
    dcr,
    AVG(dcr) OVER (PARTITION BY ym) AS monthly_mean
  FROM line_dcr
)
SELECT
  ym,
  AVG(dcr) AS actual_ratio,
  AVG(monthly_mean) AS monthly_average,
  AVG(ABS(dcr - monthly_mean)) AS avg_abs_difference
FROM monthly_mean
GROUP BY ym
ORDER BY ym ASC;
