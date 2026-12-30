-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS y,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (CASE WHEN TYPEOF((x_19.value) + (1)) = 'real' AND TYPEOF(x_19.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_19.value) + (1) END) AS y,
  (CASE WHEN TYPEOF((t_2_Reach_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_Reach_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_Reach_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Reach_RecursiveCte AS t_2_Reach_RecursiveCte, JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 100) select n from t) where n < 100)) as x_19
WHERE
  (t_2_Reach_RecursiveCte.synalog_step < 22) AND
  (t_2_Reach_RecursiveCte.y = x_19.value)),
t_0_Reach AS (SELECT
  Reach_RecursiveCte.y AS y
FROM
  t_1_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.y)
SELECT
  x_3.value AS x
FROM
  JSON_EACH(JSON_ARRAY(10, 22, 23)) as x_3
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_6.value)) AS synalog_value
  FROM
    t_0_Reach AS Reach, JSON_EACH(JSON_ARRAY(0)) as x_6
  WHERE
    (Reach.y = x_3.value)) IS NULL) ORDER BY x NULLS LAST;