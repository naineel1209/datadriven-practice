WITH preemptive_filter AS (
  SELECT owner_id, issued, expires
  FROM api_tokens
  WHERE scope = 'write'
    AND LOWER(status) = 'active'
    AND requests > 0
)
SELECT
  pf1.issued AS the_date,
  COUNT(DISTINCT pf1.owner_id) AS active_day0,
  COUNT(DISTINCT pf2.owner_id) AS active_day7
FROM preemptive_filter pf1
LEFT JOIN preemptive_filter pf2
  ON pf1.owner_id = pf2.owner_id
  AND pf2.issued <= pf1.issued + INTERVAL '7 days'
  AND (
    pf2.expires >= pf1.issued + INTERVAL '7 days'
    OR pf2.expires IS NULL
  )
GROUP BY pf1.issued
ORDER BY pf1.issued ASC
LIMIT 7
