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

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      'a' AS n,
      3 AS s
   UNION ALL
  
    SELECT
      'b' AS n,
      9 AS s
   UNION ALL
  
    SELECT
      'c' AS n,
      1 AS s
   UNION ALL
  
    SELECT
      'd' AS n,
      5 AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  tupleElement(argMax(tuple(V.n), (isNotNull((((- (V.s)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- (V.s)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- (V.s)) * toInt8(1)) - (- (toFloat64(V.s)))) > 4.6e18, 0), 'integer overflow') /* overflow */)), ifNull((((- (V.s)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- (V.s)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- (V.s)) * toInt8(1)) - (- (toFloat64(V.s)))) > 4.6e18, 0), 'integer overflow') /* overflow */) <> (((- (V.s)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- (V.s)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- (V.s)) * toInt8(1)) - (- (toFloat64(V.s)))) > 4.6e18, 0), 'integer overflow') /* overflow */), 0), if(ifNull((((- (V.s)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- (V.s)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- (V.s)) * toInt8(1)) - (- (toFloat64(V.s)))) > 4.6e18, 0), 'integer overflow') /* overflow */) <> (((- (V.s)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- (V.s)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- (V.s)) * toInt8(1)) - (- (toFloat64(V.s)))) > 4.6e18, 0), 'integer overflow') /* overflow */), 0), NULL, (((- (V.s)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- (V.s)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- (V.s)) * toInt8(1)) - (- (toFloat64(V.s)))) > 4.6e18, 0), 'integer overflow') /* overflow */)), isNotNull(V.n), V.n)), 1) AS w
FROM
  t_1_V AS V;