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

WITH t_2_Reading AS (SELECT * FROM (
  
    SELECT
      1 AS day,
      10 AS value
   UNION ALL
  
    SELECT
      2 AS day,
      12 AS value
   UNION ALL
  
    SELECT
      3 AS day,
      11 AS value
   UNION ALL
  
    SELECT
      4 AS day,
      15 AS value
   UNION ALL
  
    SELECT
      5 AS day,
      18 AS value
   UNION ALL
  
    SELECT
      6 AS day,
      18 AS value
   UNION ALL
  
    SELECT
      7 AS day,
      14 AS value
   UNION ALL
  
    SELECT
      8 AS day,
      20 AS value
   UNION ALL
  
    SELECT
      9 AS day,
      25 AS value
   UNION ALL
  
    SELECT
      10 AS day,
      22 AS value
   UNION ALL
  
    SELECT
      11 AS day,
      22 AS value
   UNION ALL
  
    SELECT
      12 AS day,
      30 AS value
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Reading.day AS day,
  (((((Reading.value) + (t_0_Reading.value)) + (t_1_Reading.value)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((Reading.value) + (t_0_Reading.value)) + (t_1_Reading.value)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((Reading.value) + (t_0_Reading.value)) + (t_1_Reading.value)) * toInt8(1)) - (((toFloat64(Reading.value)) + (toFloat64(t_0_Reading.value))) + (toFloat64(t_1_Reading.value)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS total
FROM
  t_2_Reading AS Reading, t_2_Reading AS t_0_Reading, t_2_Reading AS t_1_Reading
WHERE
  (t_0_Reading.day = ((((Reading.day) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reading.day) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reading.day) - (1)) * toInt8(1)) - ((toFloat64(Reading.day)) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) AND
  (t_1_Reading.day = ((((Reading.day) - (2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reading.day) - (2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reading.day) - (2)) * toInt8(1)) - ((toFloat64(Reading.day)) - (toFloat64(2)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) ORDER BY day, total;