-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_3_R_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS y,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (CASE WHEN TYPEOF((x_15.value) + (2)) = 'real' AND TYPEOF(x_15.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_15.value) + (2) END) AS y,
  (CASE WHEN TYPEOF((t_4_R_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_4_R_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_4_R_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_3_R_RecursiveCte AS t_4_R_RecursiveCte, JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 100) select n from t) where n < 100)) as x_15
WHERE
  ((CASE WHEN TYPEOF((x_15.value) + (2)) = 'real' AND TYPEOF(x_15.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_15.value) + (2) END) < 25) AND
  (t_4_R_RecursiveCte.synalog_step < 30) AND
  (t_4_R_RecursiveCte.y = x_15.value)),
t_2_R AS (SELECT
  R_RecursiveCte.y AS y
FROM
  t_3_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.y),
t_1_M AS (SELECT
  MAX(R.y) AS m
FROM
  t_2_R AS R)
SELECT
  t_0_M.m AS m
FROM
  t_1_M AS t_0_M ORDER BY m NULLS LAST;