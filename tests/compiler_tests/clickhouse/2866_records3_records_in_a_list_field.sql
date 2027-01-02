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

WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      CAST(tuple(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Tuple(n Nullable(String)))))), [[CAST(tuple('p') AS Tuple(n Nullable(String))), CAST(tuple('q') AS Tuple(n Nullable(String)))]]), 1), 'a') AS Tuple(items Variant(Array(Nullable(Tuple(n Nullable(String))))), name Nullable(String))) AS r
   UNION ALL
  
    SELECT
      CAST(tuple(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Tuple(n Nullable(String)))))), [[CAST(tuple('r') AS Tuple(n Nullable(String)))]]), 1), 'b') AS Tuple(items Variant(Array(Nullable(Tuple(n Nullable(String))))), name Nullable(String))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  tupleElement(T.r, 'name') AS name,
  tupleElement(x_1, 'n') AS item
FROM
  t_0_T AS T
  ARRAY JOIN arrayConcat(tupleElement(T.r, 'items')) AS x_1 ORDER BY name, item;