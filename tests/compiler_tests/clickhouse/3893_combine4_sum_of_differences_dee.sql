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

WITH t_1_O AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS c,
      30 AS amt
   UNION ALL
  
    SELECT
      2 AS id,
      'ann' AS c,
      12 AS amt
   UNION ALL
  
    SELECT
      3 AS id,
      'bob' AS c,
      50 AS amt
   UNION ALL
  
    SELECT
      4 AS id,
      'cid' AS c,
      7 AS amt
   UNION ALL
  
    SELECT
      5 AS id,
      'cid' AS c,
      7 AS amt
   UNION ALL
  
    SELECT
      6 AS id,
      'cid' AS c,
      40 AS amt
   UNION ALL
  
    SELECT
      7 AS id,
      'bob' AS c,
      5 AS amt
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (((SUM((((((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee'))) - (O.amt)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee'))) - (O.amt)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee'))) - (O.amt)) * toInt8(1)) - ((toFloat64((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee')))) - (toFloat64(O.amt)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM((((((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee'))) - (O.amt)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee'))) - (O.amt)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee'))) - (O.amt)) * toInt8(1)) - ((toFloat64((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee')))) - (toFloat64(O.amt)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM((((((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee'))) - (O.amt)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee'))) - (O.amt)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee'))) - (O.amt)) * toInt8(1)) - ((toFloat64((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee')))) - (toFloat64(O.amt)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) - (SUM(toFloat64((((((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee'))) - (O.amt)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee'))) - (O.amt)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee'))) - (O.amt)) * toInt8(1)) - ((toFloat64((SELECT
  MAX(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = 'dee')))) - (toFloat64(O.amt)))) > 4.6e18, 0), 'integer overflow') /* overflow */))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS s
FROM
  t_1_O AS O
WHERE
  (O.c = 'dee');