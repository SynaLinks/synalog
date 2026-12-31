-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_S_RecursiveCte AS (SELECT * FROM (
  SELECT
    98765 AS rest,
    0 AS sum,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  CAST((CASE WHEN ((t_3_S_RecursiveCte.rest) < 0) <> ((10) < 0) THEN CEIL(CAST(t_3_S_RecursiveCte.rest AS REAL) / NULLIF(10, 0)) ELSE FLOOR(CAST(t_3_S_RecursiveCte.rest AS REAL) / NULLIF(10, 0)) END) AS INTEGER) AS rest,
  (CASE WHEN TYPEOF((t_3_S_RecursiveCte.sum) + ((((t_3_S_RecursiveCte.rest) - (10) * CAST((t_3_S_RecursiveCte.rest) / NULLIF(10, 0) AS INTEGER))))) = 'real' AND TYPEOF(t_3_S_RecursiveCte.sum) = 'integer' AND TYPEOF((((t_3_S_RecursiveCte.rest) - (10) * CAST((t_3_S_RecursiveCte.rest) / NULLIF(10, 0) AS INTEGER)))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_S_RecursiveCte.sum) + ((((t_3_S_RecursiveCte.rest) - (10) * CAST((t_3_S_RecursiveCte.rest) / NULLIF(10, 0) AS INTEGER)))) END) AS sum,
  (CASE WHEN TYPEOF((t_3_S_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_S_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_S_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_2_S_RecursiveCte AS t_3_S_RecursiveCte
WHERE
  (t_3_S_RecursiveCte.rest > 0) AND
  (t_3_S_RecursiveCte.synalog_step < 10)),
t_1_S AS (SELECT
  S_RecursiveCte.rest AS rest,
  S_RecursiveCte.sum AS sum
FROM
  t_2_S_RecursiveCte AS S_RecursiveCte
GROUP BY S_RecursiveCte.rest, S_RecursiveCte.sum)
SELECT
  t_0_S.sum AS s
FROM
  t_1_S AS t_0_S
WHERE
  (t_0_S.rest = 0);