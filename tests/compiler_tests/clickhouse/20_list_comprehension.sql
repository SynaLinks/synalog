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

WITH t_1_Squares AS (SELECT
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [if(count() = 0, NULL, arrayMap(t -> t.2, arraySort(t -> t.1, groupArray(tuple(x_8, ((((x_8) * (x_8)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((x_8) * (x_8)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((x_8) * (x_8)) * toInt8(1)) - ((toFloat64(x_8)) * (toFloat64(x_8)))) > 4.6e18, 0), 'integer overflow') /* overflow */))))))]), 1) AS Variant(Array(Nullable(Int64)))) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN arrayMap(x -> toInt64(x), range(toUInt64(greatest(5, 0)))) AS x_8),
t_4_EvenSquares AS (SELECT
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [if(count() = 0, NULL, arrayMap(t -> t.2, arraySort(t -> t.1, groupArray(tuple(x_19, ((((x_19) * (x_19)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((x_19) * (x_19)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((x_19) * (x_19)) * toInt8(1)) - ((toFloat64(x_19)) * (toFloat64(x_19)))) > 4.6e18, 0), 'integer overflow') /* overflow */))))))]), 1) AS Variant(Array(Nullable(Int64)))) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN arrayMap(x -> toInt64(x), range(toUInt64(greatest(10, 0)))) AS x_19
WHERE
  ((moduloOrNull(x_19, 2)) = 0))
SELECT
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [t_0_Squares.synalog_value]), 1) AS Variant(Array(Nullable(Int64)))) AS squares,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [EvenSquares.synalog_value]), 1) AS Variant(Array(Nullable(Int64)))) AS even_squares
FROM
  t_1_Squares AS t_0_Squares, t_4_EvenSquares AS EvenSquares;