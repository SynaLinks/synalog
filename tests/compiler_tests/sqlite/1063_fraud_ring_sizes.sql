-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_6_HasPhone AS (SELECT * FROM (
  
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
t_5_Account AS (SELECT
  HasPhone.account AS account
FROM
  t_6_HasPhone AS HasPhone
GROUP BY HasPhone.account),
t_9_Shares AS (SELECT
  t_10_HasPhone.account AS a,
  t_11_HasPhone.account AS b
FROM
  t_6_HasPhone AS t_10_HasPhone, t_6_HasPhone AS t_11_HasPhone
WHERE
  (t_10_HasPhone.account != t_11_HasPhone.account) AND
  (t_11_HasPhone.phone = t_10_HasPhone.phone)
GROUP BY t_10_HasPhone.account, t_11_HasPhone.account),
t_8_Linked_RecursiveCte AS (SELECT * FROM (
  SELECT
    Shares.a AS a,
    Shares.b AS b,
    0 AS synalog_step
  FROM
    t_9_Shares AS Shares
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_12_Linked_RecursiveCte.a AS a,
  t_13_Shares.b AS b,
  (CASE WHEN TYPEOF((t_12_Linked_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_12_Linked_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_12_Linked_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_8_Linked_RecursiveCte AS t_12_Linked_RecursiveCte, t_9_Shares AS t_13_Shares
WHERE
  (t_12_Linked_RecursiveCte.synalog_step < 8) AND
  (t_13_Shares.a = t_12_Linked_RecursiveCte.b)),
t_7_Linked AS (SELECT
  Linked_RecursiveCte.a AS a,
  Linked_RecursiveCte.b AS b
FROM
  t_8_Linked_RecursiveCte AS Linked_RecursiveCte
GROUP BY Linked_RecursiveCte.a, Linked_RecursiveCte.b),
t_3_Member_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      t_4_Account.account AS account,
      t_4_Account.account AS other
    FROM
      t_5_Account AS t_4_Account
   UNION ALL
  
    SELECT
      Linked.a AS account,
      Linked.b AS other
    FROM
      t_7_Linked AS Linked
  
) AS UNUSED_TABLE_NAME  ),
t_2_Member AS (SELECT
  Member_MultBodyAggAux.account AS account,
  Member_MultBodyAggAux.other AS other
FROM
  t_3_Member_MultBodyAggAux AS Member_MultBodyAggAux
GROUP BY Member_MultBodyAggAux.account, Member_MultBodyAggAux.other),
t_1_Root AS (SELECT
  Member.account AS account,
  MIN(Member.other) AS root
FROM
  t_2_Member AS Member
GROUP BY Member.account)
SELECT
  t_0_Root.root AS root,
  SUM(1) AS n
FROM
  t_1_Root AS t_0_Root
GROUP BY t_0_Root.root ORDER BY root NULLS LAST;