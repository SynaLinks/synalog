-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_ApproverOf AS (SELECT * FROM (
  
    SELECT
      'eva' AS approver,
      'dan' AS requester
   UNION ALL
  
    SELECT
      'dan' AS approver,
      'cal' AS requester
   UNION ALL
  
    SELECT
      'dan' AS approver,
      'bea' AS requester
   UNION ALL
  
    SELECT
      'cal' AS approver,
      'ali' AS requester
  
) AS UNUSED_TABLE_NAME  ),
t_1_Above_RecursiveCte AS (SELECT * FROM (
  SELECT
    ApproverOf.approver AS approver,
    ApproverOf.requester AS requester,
    0 AS synalog_step
  FROM
    t_2_ApproverOf AS ApproverOf
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_4_ApproverOf.approver AS approver,
  t_3_Above_RecursiveCte.requester AS requester,
  (CASE WHEN TYPEOF((t_3_Above_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_Above_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Above_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Above_RecursiveCte AS t_3_Above_RecursiveCte, t_2_ApproverOf AS t_4_ApproverOf
WHERE
  (t_3_Above_RecursiveCte.synalog_step < 6) AND
  (t_4_ApproverOf.requester = t_3_Above_RecursiveCte.approver)),
t_0_Above AS (SELECT
  Above_RecursiveCte.approver AS approver,
  Above_RecursiveCte.requester AS requester
FROM
  t_1_Above_RecursiveCte AS Above_RecursiveCte
GROUP BY Above_RecursiveCte.approver, Above_RecursiveCte.requester)
SELECT
  Above.approver AS approver
FROM
  t_0_Above AS Above
WHERE
  (Above.requester = 'bea')
GROUP BY Above.approver ORDER BY approver NULLS LAST;