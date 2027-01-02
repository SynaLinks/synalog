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

WITH t_0_S AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      CAST(tuple('a', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[1, 2, 3]]), 1)) AS Tuple(name Nullable(String), xs Variant(Array(Nullable(Int64))))) AS r
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(tuple('b', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[4]]), 1)) AS Tuple(name Nullable(String), xs Variant(Array(Nullable(Int64))))) AS r
   UNION ALL
  
    SELECT
      3 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(tuple(tupleElement(synalog_c, 'name'), arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [tupleElement(synalog_c, 'xs')]), 1)) AS Tuple(name Nullable(String), xs Variant(Array(Nullable(Int64)))))), [CAST(tuple('c', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Float64)))), [CAST([] AS Array(Nullable(Float64)))]), 1)) AS Tuple(name Nullable(String), xs Variant(Array(Nullable(Float64)))))]), 1) AS Nullable(Tuple(name Nullable(String), xs Variant(Array(Nullable(Int64)))))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  tupleElement(S.r, 'name') AS name,
  (((SUM(x_1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(x_1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(x_1)) * toInt8(1)) - (SUM(toFloat64(x_1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_0_S AS S
  ARRAY JOIN arrayConcat(tupleElement(S.r, 'xs')) AS x_1
GROUP BY 1 ORDER BY name;