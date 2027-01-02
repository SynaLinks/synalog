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

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[1, 2, 3]]), 1) AS Variant(Array(Nullable(Int64)))) AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [CAST([] AS Array(Nullable(Float64)))]), 1) AS Variant(Array(Nullable(Int64)))) AS l
   UNION ALL
  
    SELECT
      3 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[7]]), 1) AS Variant(Array(Nullable(Int64)))) AS l
   UNION ALL
  
    SELECT
      4 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[5, 5, 9, 1]]), 1) AS Variant(Array(Nullable(Int64)))) AS l
   UNION ALL
  
    SELECT
      5 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [CAST(null AS Variant(Array(Nullable(Float64))))]), 1) AS Variant(Array(Nullable(Int64)))) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.k AS k,
  arrayElement(arrayMap(synalog_a -> if(length(synalog_a) = 0, NULL, arrayElement(synalog_a, 1)), [arraySort((synalog_x, synalog_k) -> tuple(isNull(synalog_k), ifNull(synalog_k <> synalog_k, 0), if(ifNull(synalog_k <> synalog_k, 0), NULL, synalog_k), isNull(synalog_x), ifNull(synalog_x <> synalog_x, 0), if(ifNull(synalog_x <> synalog_x, 0), NULL, synalog_x)), arrayMap(synalog_u0 -> synalog_u0, arrayConcat(t_0_L.l)), arrayMap(synalog_u0 -> (((abs((((((synalog_u0) * (synalog_u0)) - (20)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((synalog_u0) * (synalog_u0)) - (20)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((synalog_u0) * (synalog_u0)) - (20)) * toInt8(1)) - (((toFloat64(synalog_u0)) * (toFloat64(synalog_u0))) - (toFloat64(20)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((abs((((((synalog_u0) * (synalog_u0)) - (20)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((synalog_u0) * (synalog_u0)) - (20)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((synalog_u0) * (synalog_u0)) - (20)) * toInt8(1)) - (((toFloat64(synalog_u0)) * (toFloat64(synalog_u0))) - (toFloat64(20)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((abs((((((synalog_u0) * (synalog_u0)) - (20)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((synalog_u0) * (synalog_u0)) - (20)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((synalog_u0) * (synalog_u0)) - (20)) * toInt8(1)) - (((toFloat64(synalog_u0)) * (toFloat64(synalog_u0))) - (toFloat64(20)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) - (abs(toFloat64((((((synalog_u0) * (synalog_u0)) - (20)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((synalog_u0) * (synalog_u0)) - (20)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((synalog_u0) * (synalog_u0)) - (20)) * toInt8(1)) - (((toFloat64(synalog_u0)) * (toFloat64(synalog_u0))) - (toFloat64(20)))) > 4.6e18, 0), 'integer overflow') /* overflow */))))) > 4.6e18, 0), 'integer overflow') /* overflow */), arrayConcat(t_0_L.l)))]), 1) AS v
FROM
  t_1_L AS t_0_L ORDER BY k;