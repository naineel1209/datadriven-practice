WITH ranked_jobs AS (
SELECT
  job_name,
  ROW_NUMBER() OVER(ORDER BY SUM(rows_done) DESC) AS rn
FROM
  batch_jobs
GROUP BY
  job_name
ORDER BY
  rn)
SELECT
  job_name,
  rn
FROM
  ranked_jobs
WHERE
  rn <= 5
LIMIT 5
