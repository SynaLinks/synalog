-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_3_Sequel AS (SELECT * FROM (
  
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
t_2_After_RecursiveCte AS (SELECT * FROM (
  SELECT
    Sequel.book AS book,
    Sequel.next AS next,
    0 AS synalog_step
  FROM
    t_3_Sequel AS Sequel
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_4_After_RecursiveCte.book AS book,
  t_5_Sequel.next AS next,
  (CASE WHEN TYPEOF((t_4_After_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_4_After_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_4_After_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_2_After_RecursiveCte AS t_4_After_RecursiveCte, t_3_Sequel AS t_5_Sequel
WHERE
  (t_4_After_RecursiveCte.synalog_step < 6) AND
  (t_5_Sequel.book = t_4_After_RecursiveCte.next)),
t_1_After AS (SELECT
  After_RecursiveCte.book AS book,
  After_RecursiveCte.next AS next
FROM
  t_2_After_RecursiveCte AS After_RecursiveCte
GROUP BY After_RecursiveCte.book, After_RecursiveCte.next),
t_6_IsSequel AS (SELECT
  t_7_Sequel.next AS book
FROM
  t_3_Sequel AS t_7_Sequel
GROUP BY t_7_Sequel.next),
t_0_C AS (SELECT
  After.book AS book,
  SUM(1) AS n
FROM
  t_1_After AS After
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_28.value)) AS synalog_value
  FROM
    t_6_IsSequel AS IsSequel, JSON_EACH(JSON_ARRAY(0)) as x_28
  WHERE
    (IsSequel.book = After.book)) IS NULL)
GROUP BY After.book)
SELECT
  C.book AS book,
  (CASE WHEN TYPEOF((C.n) + (1)) = 'real' AND TYPEOF(C.n) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (C.n) + (1) END) AS n
FROM
  t_0_C AS C ORDER BY book NULLS LAST, n NULLS LAST;