WITH ranked_api_tokens AS (
  SELECT
    token_id,
    scope,
    requests,
    RANK() OVER(PARTITION BY scope ORDER BY requests DESC) AS rn, 
    ROUND(PERCENT_RANK() OVER(PARTITION BY scope ORDER BY requests ASC), 2) as percentile_rank
  FROM
    api_tokens
)
SELECT
  token_id,
  scope,
  requests,
  percentile_rank
FROM
  ranked_api_tokens
WHERE
  rn = 1
ORDER BY
  requests DESC,
  token_id ASC
