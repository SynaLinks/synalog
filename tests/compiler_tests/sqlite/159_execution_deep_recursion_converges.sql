WITH RECURSIVE t_1_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    x_15.value AS x,
    ((x_15.value) + (1)) AS y,
    0 AS synalog_step
  FROM
    JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 4) select n from t) where n < 4)) as x_15
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_2_Reach_RecursiveCte.x AS x,
  ((x_24.value) + (1)) AS y,
  ((t_2_Reach_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_1_Reach_RecursiveCte AS t_2_Reach_RecursiveCte, JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 4) select n from t) where n < 4)) as x_24
WHERE
  (t_2_Reach_RecursiveCte.synalog_step < 25) AND
  (t_2_Reach_RecursiveCte.y = x_24.value)),
t_0_Reach AS (SELECT
  Reach_RecursiveCte.x AS x,
  Reach_RecursiveCte.y AS y
FROM
  t_1_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.x, Reach_RecursiveCte.y)
SELECT
  SUM(1) AS n
FROM
  t_0_Reach AS Reach;