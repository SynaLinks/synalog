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

WITH t_2_S AS (SELECT * FROM (
  
    SELECT
      1 AS "order",
      5 AS s
   UNION ALL
  
    SELECT
      2 AS "order",
      9 AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  tupleElement(argMax(tuple(t_0_S."order"), (isNotNull(t_0_S.s), ifNull(t_0_S.s <> t_0_S.s, 0), if(ifNull(t_0_S.s <> t_0_S.s, 0), NULL, t_0_S.s), isNotNull(t_0_S."order"), t_0_S."order")), 1) AS "order"
FROM
  t_2_S AS t_0_S;