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

WITH t_1_W AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      'pear' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'fig' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'pear' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'fig' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'kiwi' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      null AS w
   UNION ALL
  
    SELECT
      'b' AS g,
      'kiwi' AS w
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_W.g AS g,
  (CASE WHEN COUNT(t_0_W.w) = 0 THEN NULL ELSE arraySort(groupArray(t_0_W.w))[indexOf(arrayEnumerateUniq(arraySort(groupArray(t_0_W.w))), arrayMax(arrayEnumerateUniq(arraySort(groupArray(t_0_W.w)))))] END) AS m
FROM
  t_1_W AS t_0_W
GROUP BY 1;