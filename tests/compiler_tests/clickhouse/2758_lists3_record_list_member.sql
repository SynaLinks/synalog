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

WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      CAST(tuple('a', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [['x', 'y']]), 1)) AS Tuple(name Nullable(String), tags Variant(Array(Nullable(String))))) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      CAST(tuple('b', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [CAST([] AS Array(Nullable(String)))]), 1)) AS Tuple(name Nullable(String), tags Variant(Array(Nullable(String))))) AS r
   UNION ALL
  
    SELECT
      3 AS id,
      CAST(tuple('c', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [['y']]), 1)) AS Tuple(name Nullable(String), tags Variant(Array(Nullable(String))))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.id AS id
FROM
  t_1_R AS t_0_R
  ARRAY JOIN arrayConcat(tupleElement(t_0_R.r, 'tags')) AS x_3
WHERE
  ('y' = x_3) ORDER BY id;