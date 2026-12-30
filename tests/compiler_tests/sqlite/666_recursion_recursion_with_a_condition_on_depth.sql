-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_0_R_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS x,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (CASE WHEN TYPEOF((t_1_R_RecursiveCte.x) * (2)) = 'real' AND TYPEOF(t_1_R_RecursiveCte.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_R_RecursiveCte.x) * (2) END) AS x,
  (CASE WHEN TYPEOF((t_1_R_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_1_R_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_R_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_R_RecursiveCte AS t_1_R_RecursiveCte
WHERE
  (t_1_R_RecursiveCte.x < 8) AND
  (t_1_R_RecursiveCte.synalog_step < 10))
SELECT
  R_RecursiveCte.x AS x
FROM
  t_0_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.x ORDER BY x NULLS LAST;