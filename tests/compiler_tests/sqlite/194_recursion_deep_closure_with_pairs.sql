-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    x_15.value AS x,
    (CASE WHEN TYPEOF((x_15.value) + (1)) = 'real' AND TYPEOF(x_15.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_15.value) + (1) END) AS y,
    0 AS synalog_step
  FROM
    JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 4) select n from t) where n < 4)) as x_15
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_2_Reach_RecursiveCte.x AS x,
  (CASE WHEN TYPEOF((x_24.value) + (1)) = 'real' AND TYPEOF(x_24.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_24.value) + (1) END) AS y,
  (CASE WHEN TYPEOF((t_2_Reach_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_Reach_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_Reach_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Reach_RecursiveCte AS t_2_Reach_RecursiveCte, JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 4) select n from t) where n < 4)) as x_24
WHERE
  (t_2_Reach_RecursiveCte.synalog_step < 21) AND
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