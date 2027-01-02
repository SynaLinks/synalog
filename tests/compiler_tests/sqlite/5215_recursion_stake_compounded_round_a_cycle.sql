-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_RecursiveCte AS (SELECT * FROM (
  SELECT
    Own.owner AS owner,
    Own.owned AS entity,
    1 AS hops,
    Own.percent AS stake,
    0 AS synalog_step
  FROM
    t_1_Own AS Own
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_2_C_RecursiveCte.owner AS owner,
  t_3_Own.owned AS entity,
  (CASE WHEN TYPEOF((t_2_C_RecursiveCte.hops) + (1)) = 'real' AND TYPEOF(t_2_C_RecursiveCte.hops) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_C_RecursiveCte.hops) + (1) END) AS hops,
  (CAST(t_2_C_RecursiveCte.stake AS REAL) * ((CAST(t_3_Own.percent AS REAL) / NULLIF(100, 0)))) AS stake,
  (CASE WHEN TYPEOF((t_2_C_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_C_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_C_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_C_RecursiveCte AS t_2_C_RecursiveCte, t_1_Own AS t_3_Own
WHERE
  (t_2_C_RecursiveCte.synalog_step < 4) AND
  (t_3_Own.owner = t_2_C_RecursiveCte.entity))
SELECT
  C_RecursiveCte.owner AS owner,
  C_RecursiveCte.entity AS entity,
  C_RecursiveCte.hops AS hops,
  C_RecursiveCte.stake AS stake
FROM
  t_0_C_RecursiveCte AS C_RecursiveCte
GROUP BY C_RecursiveCte.owner, C_RecursiveCte.entity, C_RecursiveCte.hops, C_RecursiveCte.stake ORDER BY hops NULLS LAST, owner NULLS LAST, entity NULLS LAST;