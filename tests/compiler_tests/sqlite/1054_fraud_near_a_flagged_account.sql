-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_0_Flagged AS (SELECT * FROM (
  
    SELECT
      'a1' AS account
   UNION ALL
  
    SELECT
      'a5' AS account
  
) AS UNUSED_TABLE_NAME  ),
t_5_HasPhone AS (SELECT * FROM (
  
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
t_3_Shares AS (SELECT
  HasPhone.account AS a,
  t_4_HasPhone.account AS b
FROM
  t_5_HasPhone AS HasPhone, t_5_HasPhone AS t_4_HasPhone
WHERE
  (HasPhone.account != t_4_HasPhone.account) AND
  (t_4_HasPhone.phone = HasPhone.phone)
GROUP BY HasPhone.account, t_4_HasPhone.account),
t_2_Linked_RecursiveCte AS (SELECT * FROM (
  SELECT
    Shares.a AS a,
    Shares.b AS b,
    0 AS synalog_step
  FROM
    t_3_Shares AS Shares
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_6_Linked_RecursiveCte.a AS a,
  t_7_Shares.b AS b,
  (CASE WHEN TYPEOF((t_6_Linked_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_6_Linked_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_6_Linked_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_2_Linked_RecursiveCte AS t_6_Linked_RecursiveCte, t_3_Shares AS t_7_Shares
WHERE
  (t_6_Linked_RecursiveCte.synalog_step < 8) AND
  (t_7_Shares.a = t_6_Linked_RecursiveCte.b)),
t_1_Linked AS (SELECT
  Linked_RecursiveCte.a AS a,
  Linked_RecursiveCte.b AS b
FROM
  t_2_Linked_RecursiveCte AS Linked_RecursiveCte
GROUP BY Linked_RecursiveCte.a, Linked_RecursiveCte.b)
SELECT
  Linked.b AS account
FROM
  t_0_Flagged AS Flagged, t_1_Linked AS Linked
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_39.value)) AS synalog_value
  FROM
    t_0_Flagged AS t_10_Flagged, JSON_EACH(JSON_ARRAY(0)) as x_39
  WHERE
    (t_10_Flagged.account = Linked.b)) IS NULL) AND
  (Linked.a = Flagged.account)
GROUP BY Linked.b ORDER BY account NULLS LAST;