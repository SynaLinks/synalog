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

WITH t_1_S AS (SELECT * FROM (
  
    SELECT
      'north' AS r,
      1 AS d,
      5 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      2 AS d,
      8 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      3 AS d,
      3 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      5 AS d,
      9 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      6 AS d,
      1 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      1 AS d,
      7 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      2 AS d,
      7 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      4 AS d,
      2 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      5 AS d,
      6 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      2 AS d,
      4 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      3 AS d,
      11 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      4 AS d,
      6 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      5 AS d,
      10 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      7 AS d,
      3 AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  tupleElement(argMax(tuple(S.d), (isNotNull((((((S.v) * (100)) - (S.d)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((S.v) * (100)) - (S.d)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((S.v) * (100)) - (S.d)) * toInt8(1)) - (((toFloat64(S.v)) * (toFloat64(100))) - (toFloat64(S.d)))) > 4.6e18, 0), 'integer overflow') /* overflow */)), ifNull((((((S.v) * (100)) - (S.d)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((S.v) * (100)) - (S.d)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((S.v) * (100)) - (S.d)) * toInt8(1)) - (((toFloat64(S.v)) * (toFloat64(100))) - (toFloat64(S.d)))) > 4.6e18, 0), 'integer overflow') /* overflow */) <> (((((S.v) * (100)) - (S.d)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((S.v) * (100)) - (S.d)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((S.v) * (100)) - (S.d)) * toInt8(1)) - (((toFloat64(S.v)) * (toFloat64(100))) - (toFloat64(S.d)))) > 4.6e18, 0), 'integer overflow') /* overflow */), 0), if(ifNull((((((S.v) * (100)) - (S.d)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((S.v) * (100)) - (S.d)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((S.v) * (100)) - (S.d)) * toInt8(1)) - (((toFloat64(S.v)) * (toFloat64(100))) - (toFloat64(S.d)))) > 4.6e18, 0), 'integer overflow') /* overflow */) <> (((((S.v) * (100)) - (S.d)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((S.v) * (100)) - (S.d)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((S.v) * (100)) - (S.d)) * toInt8(1)) - (((toFloat64(S.v)) * (toFloat64(100))) - (toFloat64(S.d)))) > 4.6e18, 0), 'integer overflow') /* overflow */), 0), NULL, (((((S.v) * (100)) - (S.d)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((S.v) * (100)) - (S.d)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((S.v) * (100)) - (S.d)) * toInt8(1)) - (((toFloat64(S.v)) * (toFloat64(100))) - (toFloat64(S.d)))) > 4.6e18, 0), 'integer overflow') /* overflow */)), isNotNull(S.d), S.d)), 1) AS d
FROM
  t_1_S AS S
WHERE
  (S.r = 'north');