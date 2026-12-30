-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS y,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (CASE WHEN TYPEOF((x_17.value) + (1)) = 'real' AND TYPEOF(x_17.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_17.value) + (1) END) AS y,
  (CASE WHEN TYPEOF((t_3_Reach_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_Reach_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Reach_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_2_Reach_RecursiveCte AS t_3_Reach_RecursiveCte, JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 100) select n from t) where n < 100)) as x_17
WHERE
  (t_3_Reach_RecursiveCte.synalog_step < 21) AND
  (t_3_Reach_RecursiveCte.y = x_17.value)),
t_1_Reach AS (SELECT
  Reach_RecursiveCte.y AS y
FROM
  t_2_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.y),
t_0_Far AS (SELECT
  MAX(Reach.y) AS m
FROM
  t_1_Reach AS Reach),
t_4_Count AS (SELECT
  SUM(1) AS n
FROM
  t_1_Reach AS t_5_Reach)
SELECT
  Far.m AS m,
  Count.n AS n
FROM
  t_0_Far AS Far, t_4_Count AS Count;