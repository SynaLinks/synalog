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

WITH t_1_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      CAST(tuple(31, CAST(tuple('paris') AS Tuple(city Nullable(String))), 'ann', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [['a', 'b']]), 1)) AS Tuple(age Nullable(Int64), home Nullable(Tuple(city Nullable(String))), name Nullable(String), tags Variant(Array(Nullable(String))))) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(tuple(tupleElement(synalog_c, 'age'), tupleElement(synalog_c, 'home'), tupleElement(synalog_c, 'name'), arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [tupleElement(synalog_c, 'tags')]), 1)) AS Tuple(age Nullable(Int64), home Nullable(Tuple(city Nullable(String))), name Nullable(String), tags Variant(Array(Nullable(String)))))), [CAST(tuple(null, CAST(tuple('oslo') AS Tuple(city Nullable(String))), 'bob', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [CAST([] AS Array(Nullable(String)))]), 1)) AS Tuple(age Nullable(Float64), home Nullable(Tuple(city Nullable(String))), name Nullable(String), tags Variant(Array(Nullable(String)))))]), 1) AS Nullable(Tuple(age Nullable(Int64), home Nullable(Tuple(city Nullable(String))), name Nullable(String), tags Variant(Array(Nullable(String)))))) AS r
   UNION ALL
  
    SELECT
      3 AS id,
      CAST(tuple(45, CAST(tuple('paris') AS Tuple(city Nullable(String))), 'cid', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [['c']]), 1)) AS Tuple(age Nullable(Int64), home Nullable(Tuple(city Nullable(String))), name Nullable(String), tags Variant(Array(Nullable(String))))) AS r
   UNION ALL
  
    SELECT
      4 AS id,
      CAST(tuple(22, CAST(tuple(null) AS Tuple(city Nullable(String))), 'dee', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [['a']]), 1)) AS Tuple(age Nullable(Int64), home Nullable(Tuple(city Nullable(String))), name Nullable(String), tags Variant(Array(Nullable(String))))) AS r
   UNION ALL
  
    SELECT
      5 AS id,
      CAST(tuple(38, CAST(tuple('rome') AS Tuple(city Nullable(String))), 'eve', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [['b', 'c', 'd']]), 1)) AS Tuple(age Nullable(Int64), home Nullable(Tuple(city Nullable(String))), name Nullable(String), tags Variant(Array(Nullable(String))))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  tupleElement(argMax(tuple(tupleElement(tupleElement(P.r, 'home'), 'city')), (isNotNull(tupleElement(P.r, 'age')), ifNull(tupleElement(P.r, 'age') <> tupleElement(P.r, 'age'), 0), if(ifNull(tupleElement(P.r, 'age') <> tupleElement(P.r, 'age'), 0), NULL, tupleElement(P.r, 'age')), isNotNull(tupleElement(tupleElement(P.r, 'home'), 'city')), tupleElement(tupleElement(P.r, 'home'), 'city'))), 1) AS c
FROM
  t_1_P AS P
WHERE
  (tupleElement(P.r, 'age') IS NOT null);