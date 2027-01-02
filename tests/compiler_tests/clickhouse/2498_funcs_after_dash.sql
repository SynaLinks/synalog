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

WITH t_0_C AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'AB-001' AS code,
      'north' AS zone,
      12.5 AS x
   UNION ALL
  
    SELECT
      2 AS id,
      'AB-017' AS code,
      'south' AS zone,
      -3.75 AS x
   UNION ALL
  
    SELECT
      3 AS id,
      'XY-200' AS code,
      'north' AS zone,
      0.0 AS x
   UNION ALL
  
    SELECT
      4 AS id,
      'XY-031' AS code,
      'east' AS zone,
      7.0 AS x
   UNION ALL
  
    SELECT
      5 AS id,
      'QZ-999' AS code,
      'south' AS zone,
      -12.25 AS x
   UNION ALL
  
    SELECT
      6 AS id,
      'AB-120' AS code,
      'east' AS zone,
      99.9 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  C.id AS id,
  substringUTF8(C.code, ((((toInt64(positionUTF8(C.code, '-'))) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(positionUTF8(C.code, '-'))) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(positionUTF8(C.code, '-'))) + (1)) * toInt8(1)) - ((toFloat64(toInt64(positionUTF8(C.code, '-')))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */), 10) AS s
FROM
  t_0_C AS C ORDER BY id, s;