-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_R_RecursiveCte_base AS (SELECT * FROM (
  
    SELECT
      1 AS x,
      0 AS synalog_step
   UNION ALL
  
    SELECT
      10 AS x,
      0 AS synalog_step
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_RecursiveCte AS (SELECT * FROM (
  SELECT
    R_RecursiveCte_base.x AS x,
    R_RecursiveCte_base.synalog_step AS synalog_step
  FROM
    t_1_R_RecursiveCte_base AS R_RecursiveCte_base
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (CASE WHEN TYPEOF((t_2_R_RecursiveCte.x) + (1)) = 'real' AND TYPEOF(t_2_R_RecursiveCte.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_R_RecursiveCte.x) + (1) END) AS x,
  (CASE WHEN TYPEOF((t_2_R_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_R_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_R_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_R_RecursiveCte AS t_2_R_RecursiveCte
WHERE
  (((((t_2_R_RecursiveCte.x) - (10) * CAST((t_2_R_RecursiveCte.x) / NULLIF(10, 0) AS INTEGER))) = 0) OR (t_2_R_RecursiveCte.x = 1)) AND
  (t_2_R_RecursiveCte.synalog_step < 3))
SELECT
  R_RecursiveCte.x AS x
FROM
  t_0_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.x ORDER BY x NULLS LAST;