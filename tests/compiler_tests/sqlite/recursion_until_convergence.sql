WITH RECURSIVE t_0_Test_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS y
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((x_9.value) + (1)) AS y
FROM
  t_0_Test_RecursiveCte AS t_1_Test_RecursiveCte, JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 10) select n from t) where n < 10)) as x_9
WHERE
  (t_1_Test_RecursiveCte.y = x_9.value))
SELECT
  Test_RecursiveCte.y AS y
FROM
  t_0_Test_RecursiveCte AS Test_RecursiveCte
GROUP BY Test_RecursiveCte.y;