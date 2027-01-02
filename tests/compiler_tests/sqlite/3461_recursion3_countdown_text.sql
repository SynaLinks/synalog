-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_C_RecursiveCte AS (SELECT * FROM (
  SELECT
    5 AS n,
    '5' AS s,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (CASE WHEN TYPEOF((t_2_C_RecursiveCte.n) - (1)) = 'real' AND TYPEOF(t_2_C_RecursiveCte.n) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_C_RecursiveCte.n) - (1) END) AS n,
  ((((t_2_C_RecursiveCte.s) || (' '))) || (SYNALOG_NUMBER_TEXT((CASE WHEN TYPEOF((t_2_C_RecursiveCte.n) - (1)) = 'real' AND TYPEOF(t_2_C_RecursiveCte.n) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_C_RecursiveCte.n) - (1) END)))) AS s,
  (CASE WHEN TYPEOF((t_2_C_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_C_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_C_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_C_RecursiveCte AS t_2_C_RecursiveCte
WHERE
  (t_2_C_RecursiveCte.n > 1) AND
  (t_2_C_RecursiveCte.synalog_step < 5000)),
t_0_C AS (SELECT
  C_RecursiveCte.n AS n,
  C_RecursiveCte.s AS s
FROM
  t_1_C_RecursiveCte AS C_RecursiveCte
GROUP BY C_RecursiveCte.n, C_RecursiveCte.s)
SELECT
  C.s AS s
FROM
  t_0_C AS C
WHERE
  (C.n = 1);