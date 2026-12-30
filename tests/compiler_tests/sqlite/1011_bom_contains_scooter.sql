-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_Uses AS (SELECT * FROM (
  
    SELECT
      'bike' AS part,
      'frame' AS component,
      1 AS qty
   UNION ALL
  
    SELECT
      'bike' AS part,
      'wheel' AS component,
      2 AS qty
   UNION ALL
  
    SELECT
      'wheel' AS part,
      'rim' AS component,
      1 AS qty
   UNION ALL
  
    SELECT
      'wheel' AS part,
      'spoke' AS component,
      32 AS qty
   UNION ALL
  
    SELECT
      'wheel' AS part,
      'hub' AS component,
      1 AS qty
   UNION ALL
  
    SELECT
      'hub' AS part,
      'bearing' AS component,
      2 AS qty
   UNION ALL
  
    SELECT
      'frame' AS part,
      'tube' AS component,
      3 AS qty
   UNION ALL
  
    SELECT
      'scooter' AS part,
      'wheel' AS component,
      2 AS qty
   UNION ALL
  
    SELECT
      'scooter' AS part,
      'deck' AS component,
      1 AS qty
  
) AS UNUSED_TABLE_NAME  ),
t_1_Contains_RecursiveCte AS (SELECT * FROM (
  SELECT
    Uses.part AS part,
    Uses.component AS component,
    0 AS synalog_step
  FROM
    t_2_Uses AS Uses
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_Contains_RecursiveCte.part AS part,
  t_4_Uses.component AS component,
  (CASE WHEN TYPEOF((t_3_Contains_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_Contains_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Contains_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Contains_RecursiveCte AS t_3_Contains_RecursiveCte, t_2_Uses AS t_4_Uses
WHERE
  (t_3_Contains_RecursiveCte.synalog_step < 6) AND
  (t_4_Uses.part = t_3_Contains_RecursiveCte.component)),
t_0_Contains AS (SELECT
  Contains_RecursiveCte.part AS part,
  Contains_RecursiveCte.component AS component
FROM
  t_1_Contains_RecursiveCte AS Contains_RecursiveCte
GROUP BY Contains_RecursiveCte.part, Contains_RecursiveCte.component)
SELECT
  Contains.component AS component
FROM
  t_0_Contains AS Contains
WHERE
  (Contains.part = 'scooter')
GROUP BY Contains.component ORDER BY component NULLS LAST;