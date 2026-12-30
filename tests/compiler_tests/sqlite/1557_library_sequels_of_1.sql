-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_1_After_RecursiveCte AS (SELECT * FROM (
  SELECT
    Sequel.book AS book,
    Sequel.next AS next,
    0 AS synalog_step
  FROM
    t_2_Sequel AS Sequel
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_After_RecursiveCte.book AS book,
  t_4_Sequel.next AS next,
  (CASE WHEN TYPEOF((t_3_After_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_After_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_After_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_After_RecursiveCte AS t_3_After_RecursiveCte, t_2_Sequel AS t_4_Sequel
WHERE
  (t_3_After_RecursiveCte.synalog_step < 6) AND
  (t_4_Sequel.book = t_3_After_RecursiveCte.next)),
t_0_After AS (SELECT
  After_RecursiveCte.book AS book,
  After_RecursiveCte.next AS next
FROM
  t_1_After_RecursiveCte AS After_RecursiveCte
GROUP BY After_RecursiveCte.book, After_RecursiveCte.next)
SELECT
  After.next AS next
FROM
  t_0_After AS After
WHERE
  (After.book = 1) ORDER BY next NULLS LAST;