-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET allow_experimental_nullable_tuple_type = 1;
SET transform_null_in = 1;
SET allow_suspicious_types_in_group_by = 1;
SET allow_suspicious_types_in_order_by = 1;

WITH t_2_ApproverOf AS (SELECT * FROM (
  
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
t_1_Requester AS (SELECT
  ApproverOf.requester AS requester
FROM
  t_2_ApproverOf AS ApproverOf
GROUP BY 1),
t_4_Effective_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      t_5_ApproverOf.approver AS approver,
      t_5_ApproverOf.requester AS requester
    FROM
      t_2_ApproverOf AS t_5_ApproverOf
    WHERE
      NOT (t_5_ApproverOf.approver IS NOT NULL AND if(toTypeName(t_5_ApproverOf.approver) LIKE '%Float%' AND CAST(t_5_ApproverOf.approver AS Nullable(String)) = '-0', '0', CAST(t_5_ApproverOf.approver AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
        'dan' AS synalog_k0
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      GROUP BY 1) AS synalog_m))
   UNION ALL
  
    SELECT
      'fay' AS approver,
      t_6_ApproverOf.requester AS requester
    FROM
      t_2_ApproverOf AS t_6_ApproverOf
    WHERE
      (t_6_ApproverOf.approver = 'dan')
  
) AS UNUSED_TABLE_NAME  ),
t_3_Effective AS (SELECT
  Effective_MultBodyAggAux.approver AS approver,
  Effective_MultBodyAggAux.requester AS requester
FROM
  t_4_Effective_MultBodyAggAux AS Effective_MultBodyAggAux
GROUP BY 1, 2)
SELECT
  t_0_Requester.requester AS requester
FROM
  t_1_Requester AS t_0_Requester
WHERE
  NOT (t_0_Requester.requester IS NOT NULL AND if(toTypeName(t_0_Requester.requester) LIKE '%Float%' AND CAST(t_0_Requester.requester AS Nullable(String)) = '-0', '0', CAST(t_0_Requester.requester AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    Effective.requester AS synalog_k0
  FROM
    t_3_Effective AS Effective
  GROUP BY 1) AS synalog_m)) ORDER BY requester;