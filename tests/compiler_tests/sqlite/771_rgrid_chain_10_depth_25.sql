WITH RECURSIVE t_0_R_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS x,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((x_12.value) + (1)) AS x,
  ((t_1_R_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_R_RecursiveCte AS t_1_R_RecursiveCte, JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 10) select n from t) where n < 10)) as x_12
WHERE
  (t_1_R_RecursiveCte.synalog_step < 25) AND
  (t_1_R_RecursiveCte.x = x_12.value))
SELECT
  R_RecursiveCte.x AS x
FROM
  t_0_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.x ORDER BY x NULLS LAST;