-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_ParentOf AS (SELECT * FROM (
  
    SELECT
      1 AS parent_id,
      2 AS child_id
   UNION ALL
  
    SELECT
      2 AS parent_id,
      3 AS child_id
   UNION ALL
  
    SELECT
      3 AS parent_id,
      1 AS child_id
   UNION ALL
  
    SELECT
      3 AS parent_id,
      4 AS child_id
  
) AS UNUSED_TABLE_NAME  ),
t_1_Anc_RecursiveCte AS (SELECT * FROM (
  SELECT
    ParentOf.parent_id AS a,
    ParentOf.child_id AS d,
    0 AS synalog_step
  FROM
    t_2_ParentOf AS ParentOf
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_Anc_RecursiveCte.a AS a,
  t_4_ParentOf.child_id AS d,
  (CASE WHEN TYPEOF((t_3_Anc_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_Anc_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Anc_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Anc_RecursiveCte AS t_3_Anc_RecursiveCte, t_2_ParentOf AS t_4_ParentOf
WHERE
  (t_3_Anc_RecursiveCte.synalog_step < 8) AND
  (t_4_ParentOf.parent_id = t_3_Anc_RecursiveCte.d)),
t_0_Anc AS (SELECT
  Anc_RecursiveCte.a AS a,
  Anc_RecursiveCte.d AS d
FROM
  t_1_Anc_RecursiveCte AS Anc_RecursiveCte
GROUP BY Anc_RecursiveCte.a, Anc_RecursiveCte.d)
SELECT
  Anc.a AS n
FROM
  t_0_Anc AS Anc
WHERE
  (Anc.d = Anc.a)
GROUP BY Anc.a ORDER BY n NULLS LAST;