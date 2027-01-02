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

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      toFloat64(3) AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      toFloat64(1) AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      toFloat64(3) AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      toFloat64(1) AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      toFloat64(2) AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      null AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      2.5 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      toFloat64(4) AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      2.5 AS x
   UNION ALL
  
    SELECT
      'c' AS g,
      toFloat64(7) AS x
   UNION ALL
  
    SELECT
      'd' AS g,
      null AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  (CASE WHEN COUNT(if(V.x = 0, abs(V.x), V.x)) = 0 THEN NULL ELSE arraySort(groupArray(if(V.x = 0, abs(V.x), V.x)))[indexOf(arrayEnumerateUniq(arraySort(groupArray(if(V.x = 0, abs(V.x), V.x)))), arrayMax(arrayEnumerateUniq(arraySort(groupArray(if(V.x = 0, abs(V.x), V.x))))))] END) AS m
FROM
  t_0_V AS V
GROUP BY 1;