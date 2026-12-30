-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_R_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS x,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  2 AS x,
  (CASE WHEN TYPEOF((t_2_R_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_R_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_R_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_R_RecursiveCte AS t_2_R_RecursiveCte
WHERE
  (t_2_R_RecursiveCte.synalog_step < 5) AND
  (t_2_R_RecursiveCte.x = 1)),
t_0_R AS (SELECT
  R_RecursiveCte.x AS x
FROM
  t_1_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.x)
SELECT
  SUM(1) AS n
FROM
  JSON_EACH(JSON_ARRAY(1, 2, 3, 4)) as x_2
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_5.value)) AS synalog_value
  FROM
    t_0_R AS R, JSON_EACH(JSON_ARRAY(0)) as x_5
  WHERE
    (R.x = x_2.value)) IS NULL);