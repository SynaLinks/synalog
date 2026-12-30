-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_3_A_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS y,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (CASE WHEN TYPEOF((x_14.value) + (1)) = 'real' AND TYPEOF(x_14.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_14.value) + (1) END) AS y,
  (CASE WHEN TYPEOF((t_4_A_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_4_A_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_4_A_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_3_A_RecursiveCte AS t_4_A_RecursiveCte, JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 100) select n from t) where n < 100)) as x_14
WHERE
  (t_4_A_RecursiveCte.synalog_step < 21) AND
  (t_4_A_RecursiveCte.y = x_14.value)),
t_2_A AS (SELECT
  A_RecursiveCte.y AS y
FROM
  t_3_A_RecursiveCte AS A_RecursiveCte
GROUP BY A_RecursiveCte.y),
t_6_B_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS y,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (CASE WHEN TYPEOF((x_27.value) + (1)) = 'real' AND TYPEOF(x_27.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_27.value) + (1) END) AS y,
  (CASE WHEN TYPEOF((t_7_B_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_7_B_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_7_B_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_6_B_RecursiveCte AS t_7_B_RecursiveCte, JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 100) select n from t) where n < 100)) as x_27
WHERE
  (t_7_B_RecursiveCte.synalog_step < 22) AND
  (t_7_B_RecursiveCte.y = x_27.value)),
t_5_B AS (SELECT
  B_RecursiveCte.y AS y
FROM
  t_6_B_RecursiveCte AS B_RecursiveCte
GROUP BY B_RecursiveCte.y)
SELECT
  MAX(t_0_A.y) AS a,
  MAX(t_1_B.y) AS b
FROM
  t_2_A AS t_0_A, t_5_B AS t_1_B;