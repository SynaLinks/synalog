WITH RECURSIVE t_0_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS y
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((x_9.value) + (1)) AS y
FROM
  t_0_Reach_RecursiveCte AS t_1_Reach_RecursiveCte, JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 10) select n from t) where n < 10)) as x_9
WHERE
  (t_1_Reach_RecursiveCte.y = x_9.value))
SELECT
  Reach_RecursiveCte.y AS y
FROM
  t_0_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.y ORDER BY y NULLS LAST;