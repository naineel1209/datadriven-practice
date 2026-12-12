WITH ranked_employees AS (
  SELECT
    *,
    DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS rn
  FROM
    employees
)
SELECT
  DISTINCT
    department,
    salary AS second_highest_salary
FROM
  ranked_employees
WHERE
  rn = 2
ORDER BY
  department
