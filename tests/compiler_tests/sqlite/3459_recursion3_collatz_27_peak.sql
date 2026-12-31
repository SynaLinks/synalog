-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_C_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS i,
    27 AS x,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (CASE WHEN TYPEOF((t_2_C_RecursiveCte.i) + (1)) = 'real' AND TYPEOF(t_2_C_RecursiveCte.i) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_C_RecursiveCte.i) + (1) END) AS i,
  CASE WHEN ((((t_2_C_RecursiveCte.x) - (2) * CAST((t_2_C_RecursiveCte.x) / NULLIF(2, 0) AS INTEGER))) = 0) THEN CAST((CASE WHEN ((t_2_C_RecursiveCte.x) < 0) <> ((2) < 0) THEN CEIL(CAST(t_2_C_RecursiveCte.x AS REAL) / NULLIF(2, 0)) ELSE FLOOR(CAST(t_2_C_RecursiveCte.x AS REAL) / NULLIF(2, 0)) END) AS INTEGER) ELSE (CASE WHEN TYPEOF(((3) * (t_2_C_RecursiveCte.x)) + (1)) = 'real' AND TYPEOF(t_2_C_RecursiveCte.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((3) * (t_2_C_RecursiveCte.x)) + (1) END) END AS x,
  (CASE WHEN TYPEOF((t_2_C_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_C_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_C_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_C_RecursiveCte AS t_2_C_RecursiveCte
WHERE
  (t_2_C_RecursiveCte.x != 1) AND
  (t_2_C_RecursiveCte.synalog_step < 120)),
t_0_C AS (SELECT
  C_RecursiveCte.i AS i,
  C_RecursiveCte.x AS x
FROM
  t_1_C_RecursiveCte AS C_RecursiveCte
GROUP BY C_RecursiveCte.i, C_RecursiveCte.x)
SELECT
  MAX(C.x) AS m
FROM
  t_0_C AS C;