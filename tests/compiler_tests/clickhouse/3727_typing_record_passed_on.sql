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

WITH t_0_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      CAST(tuple('a', 1.5, arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [['x']]), 1)) AS Tuple(name Nullable(String), score Nullable(Float64), tags Variant(Array(Nullable(String))))) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      CAST(tuple('b', null, arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [CAST([] AS Array(Nullable(String)))]), 1)) AS Tuple(name Nullable(String), score Nullable(Float64), tags Variant(Array(Nullable(String))))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P.id AS id,
  tupleElement(P.r, 'name') AS name,
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [tupleElement(P.r, 'tags')]), 1) AS n,
  tupleElement(P.r, 'score') AS s
FROM
  t_0_P AS P ORDER BY id;