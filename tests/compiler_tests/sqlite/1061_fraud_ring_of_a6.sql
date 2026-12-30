-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_4_HasPhone AS (SELECT * FROM (
  
    SELECT
      'a1' AS account,
      '555-1' AS phone
   UNION ALL
  
    SELECT
      'a2' AS account,
      '555-1' AS phone
   UNION ALL
  
    SELECT
      'a2' AS account,
      '555-2' AS phone
   UNION ALL
  
    SELECT
      'a3' AS account,
      '555-2' AS phone
   UNION ALL
  
    SELECT
      'a4' AS account,
      '555-3' AS phone
   UNION ALL
  
    SELECT
      'a5' AS account,
      '555-4' AS phone
   UNION ALL
  
    SELECT
      'a6' AS account,
      '555-4' AS phone
   UNION ALL
  
    SELECT
      'a7' AS account,
      '555-9' AS phone
  
) AS UNUSED_TABLE_NAME  ),
t_2_Shares AS (SELECT
  HasPhone.account AS a,
  t_3_HasPhone.account AS b
FROM
  t_4_HasPhone AS HasPhone, t_4_HasPhone AS t_3_HasPhone
WHERE
  (HasPhone.account != t_3_HasPhone.account) AND
  (t_3_HasPhone.phone = HasPhone.phone)
GROUP BY HasPhone.account, t_3_HasPhone.account),
t_1_Linked_RecursiveCte AS (SELECT * FROM (
  SELECT
    Shares.a AS a,
    Shares.b AS b,
    0 AS synalog_step
  FROM
    t_2_Shares AS Shares
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_5_Linked_RecursiveCte.a AS a,
  t_6_Shares.b AS b,
  (CASE WHEN TYPEOF((t_5_Linked_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_5_Linked_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_5_Linked_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Linked_RecursiveCte AS t_5_Linked_RecursiveCte, t_2_Shares AS t_6_Shares
WHERE
  (t_5_Linked_RecursiveCte.synalog_step < 8) AND
  (t_6_Shares.a = t_5_Linked_RecursiveCte.b)),
t_0_Linked AS (SELECT
  Linked_RecursiveCte.a AS a,
  Linked_RecursiveCte.b AS b
FROM
  t_1_Linked_RecursiveCte AS Linked_RecursiveCte
GROUP BY Linked_RecursiveCte.a, Linked_RecursiveCte.b)
SELECT
  Linked.b AS b
FROM
  t_0_Linked AS Linked
WHERE
  (Linked.b != 'a6') AND
  (Linked.a = 'a6')
GROUP BY Linked.b ORDER BY b NULLS LAST;