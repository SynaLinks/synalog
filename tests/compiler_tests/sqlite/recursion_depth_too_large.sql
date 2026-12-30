-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_0_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS y,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (CASE WHEN TYPEOF((x_12.value) + (1)) = 'real' AND TYPEOF(x_12.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_12.value) + (1) END) AS y,
  (CASE WHEN TYPEOF((t_1_Reach_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_1_Reach_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_Reach_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_Reach_RecursiveCte AS t_1_Reach_RecursiveCte, JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 10) select n from t) where n < 10)) as x_12
WHERE
  (t_1_Reach_RecursiveCte.synalog_step < 5000) AND
  (t_1_Reach_RecursiveCte.y = x_12.value))
SELECT
  Reach_RecursiveCte.y AS y
FROM
  t_0_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.y ORDER BY y NULLS LAST;