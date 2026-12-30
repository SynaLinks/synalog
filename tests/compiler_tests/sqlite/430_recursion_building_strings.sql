-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_0_W_RecursiveCte AS (SELECT * FROM (
  SELECT
    'a' AS w,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((t_1_W_RecursiveCte.w) || ('a')) AS w,
  (CASE WHEN TYPEOF((t_1_W_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_1_W_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_W_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_W_RecursiveCte AS t_1_W_RecursiveCte
WHERE
  (LENGTH(t_1_W_RecursiveCte.w) < 3) AND
  (t_1_W_RecursiveCte.synalog_step < 5))
SELECT
  W_RecursiveCte.w AS w
FROM
  t_0_W_RecursiveCte AS W_RecursiveCte
GROUP BY W_RecursiveCte.w ORDER BY w NULLS LAST;