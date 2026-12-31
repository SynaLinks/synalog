-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_0_F_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS a,
    1 AS b,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_1_F_RecursiveCte.b AS a,
  (CASE WHEN TYPEOF((t_1_F_RecursiveCte.a) + (t_1_F_RecursiveCte.b)) = 'real' AND TYPEOF(t_1_F_RecursiveCte.a) = 'integer' AND TYPEOF(t_1_F_RecursiveCte.b) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_F_RecursiveCte.a) + (t_1_F_RecursiveCte.b) END) AS b,
  (CASE WHEN TYPEOF((t_1_F_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_1_F_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_F_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_F_RecursiveCte AS t_1_F_RecursiveCte
WHERE
  (t_1_F_RecursiveCte.b < 20) AND
  (t_1_F_RecursiveCte.synalog_step < 10))
SELECT
  F_RecursiveCte.a AS a,
  F_RecursiveCte.b AS b
FROM
  t_0_F_RecursiveCte AS F_RecursiveCte
GROUP BY F_RecursiveCte.a, F_RecursiveCte.b ORDER BY a NULLS LAST, b NULLS LAST;