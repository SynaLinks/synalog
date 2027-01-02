-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_0_T_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS n,
    1 AS t,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (CASE WHEN TYPEOF((t_1_T_RecursiveCte.n) + (1)) = 'real' AND TYPEOF(t_1_T_RecursiveCte.n) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_T_RecursiveCte.n) + (1) END) AS n,
  (CASE WHEN TYPEOF(((t_1_T_RecursiveCte.t) + (t_1_T_RecursiveCte.n)) + (1)) = 'real' AND TYPEOF(t_1_T_RecursiveCte.t) = 'integer' AND TYPEOF(t_1_T_RecursiveCte.n) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((t_1_T_RecursiveCte.t) + (t_1_T_RecursiveCte.n)) + (1) END) AS t,
  (CASE WHEN TYPEOF((t_1_T_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_1_T_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_T_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_T_RecursiveCte AS t_1_T_RecursiveCte
WHERE
  (t_1_T_RecursiveCte.n < 6) AND
  (t_1_T_RecursiveCte.synalog_step < 5000))
SELECT
  T_RecursiveCte.n AS n,
  T_RecursiveCte.t AS t
FROM
  t_0_T_RecursiveCte AS T_RecursiveCte
GROUP BY T_RecursiveCte.n, T_RecursiveCte.t ORDER BY n NULLS LAST;