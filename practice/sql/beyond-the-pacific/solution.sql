-- WITH ap_charges_svc AS (
--   SELECT
--     DISTINCT svc_name
--   FROM
--     cloud_costs
--   WHERE
--     region LIKE 'ap-%'
-- ), clean_costs AS (
-- -- LEFT ANTI JOIN
--   SELECT
--     cc.svc_name,
--     cc.amount
--   FROM
--     cloud_costs cc
--   LEFT JOIN
--     ap_charges_svc acs
--   ON
--     cc.svc_name = acs.svc_name
--   WHERE
--     acs.svc_name IS NULL
--   AND
--     LOWER(provider) IN ('gcp', 'aws')
-- )
-- SELECT
--   svc_name,
--   MAX(amount) AS max_amount
-- FROM
--   clean_costs 
-- GROUP BY
--   svc_name
-- HAVING
--   AVG(amount) >= 800


SELECT
  svc_name,
  MAX(amount) AS max_amount
FROM cloud_costs
WHERE LOWER(provider) IN ('aws', 'gcp')
  AND svc_name NOT IN (
    SELECT DISTINCT
      svc_name
    FROM cloud_costs
    WHERE region LIKE 'ap-%'
      OR region LIKE 'asia-%'
  )
GROUP BY svc_name
HAVING AVG(amount) >= 800
