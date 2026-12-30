-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_3_Uses AS (SELECT * FROM (
  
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
t_2_Contains_RecursiveCte AS (SELECT * FROM (
  SELECT
    Uses.part AS part,
    Uses.component AS component,
    0 AS synalog_step
  FROM
    t_3_Uses AS Uses
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_4_Contains_RecursiveCte.part AS part,
  t_5_Uses.component AS component,
  (CASE WHEN TYPEOF((t_4_Contains_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_4_Contains_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_4_Contains_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_2_Contains_RecursiveCte AS t_4_Contains_RecursiveCte, t_3_Uses AS t_5_Uses
WHERE
  (t_4_Contains_RecursiveCte.synalog_step < 6) AND
  (t_5_Uses.part = t_4_Contains_RecursiveCte.component)),
t_1_Contains AS (SELECT
  Contains_RecursiveCte.part AS part,
  Contains_RecursiveCte.component AS component
FROM
  t_2_Contains_RecursiveCte AS Contains_RecursiveCte
GROUP BY Contains_RecursiveCte.part, Contains_RecursiveCte.component),
t_6_Supplies AS (SELECT * FROM (
  
    SELECT
      'rim' AS component,
      'acme' AS supplier
   UNION ALL
  
    SELECT
      'spoke' AS component,
      'acme' AS supplier
   UNION ALL
  
    SELECT
      'bearing' AS component,
      'bolt' AS supplier
   UNION ALL
  
    SELECT
      'tube' AS component,
      'steelco' AS supplier
   UNION ALL
  
    SELECT
      'deck' AS component,
      'steelco' AS supplier
   UNION ALL
  
    SELECT
      'hub' AS component,
      'bolt' AS supplier
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      Supplies.supplier AS supplier
    FROM
      t_1_Contains AS Contains, t_6_Supplies AS Supplies
    WHERE
      (Contains.part = 'bearing') AND
      (Supplies.component = Contains.component)
   UNION ALL
  
    SELECT
      t_7_Supplies.supplier AS supplier
    FROM
      t_6_Supplies AS t_7_Supplies
    WHERE
      (t_7_Supplies.component = 'bearing')
  
) AS UNUSED_TABLE_NAME  )
SELECT
  S_MultBodyAggAux.supplier AS supplier
FROM
  t_0_S_MultBodyAggAux AS S_MultBodyAggAux
GROUP BY S_MultBodyAggAux.supplier ORDER BY supplier NULLS LAST;