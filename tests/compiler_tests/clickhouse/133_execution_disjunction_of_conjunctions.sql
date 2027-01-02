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

SELECT * FROM (
  
    SELECT
      x_3 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [1, 2, 3, 4] AS x_3
    WHERE
      (x_3 > 0) AND
      (x_3 < 2)
   UNION ALL
  
    SELECT
      4 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [1, 2, 3, 4] AS x_3
    WHERE
      (x_3 = 4)
  
) AS UNUSED_TABLE_NAME  ORDER BY x ;