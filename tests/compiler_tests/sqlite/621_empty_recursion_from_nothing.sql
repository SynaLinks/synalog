WITH RECURSIVE t_0_R_RecursiveCte AS (SELECT * FROM (
  SELECT
    x_7.value AS x,
    0 AS synalog_step
  FROM
    JSON_EACH(JSON_ARRAY(1)) as x_7
  WHERE
    (x_7.value > 5)
) AS UNUSED_TABLE_NAME
UNION
SELECT
  2 AS x,
  ((t_1_R_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_R_RecursiveCte AS t_1_R_RecursiveCte
WHERE
  (t_1_R_RecursiveCte.synalog_step < 5) AND
  (t_1_R_RecursiveCte.x = 1))
SELECT
  R_RecursiveCte.x AS x
FROM
  t_0_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.x ORDER BY x NULLS LAST;