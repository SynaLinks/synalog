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
      1 AS k,
      3 AS x,
      'ab' AS s
   UNION ALL
  
    SELECT
      2 AS k,
      -4 AS x,
      'hello' AS s
   UNION ALL
  
    SELECT
      3 AS k,
      0 AS x,
      '' AS s
   UNION ALL
  
    SELECT
      4 AS k,
      null AS x,
      'x' AS s
   UNION ALL
  
    SELECT
      5 AS k,
      12 AS x,
      null AS s
   UNION ALL
  
    SELECT
      6 AS k,
      7 AS x,
      'seven' AS s
  
) AS UNUSED_TABLE_NAME  ),
t_2_Rate AS (SELECT * FROM (
  
    SELECT
      'ab' AS s,
      2 AS r
   UNION ALL
  
    SELECT
      'hello' AS s,
      5 AS r
   UNION ALL
  
    SELECT
      'x' AS s,
      10 AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_V.k AS k,
  ((((Rate.r) * (toInt64(lengthUTF8(t_0_V.s)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Rate.r) * (toInt64(lengthUTF8(t_0_V.s)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Rate.r) * (toInt64(lengthUTF8(t_0_V.s)))) * toInt8(1)) - ((toFloat64(Rate.r)) * (toFloat64(toInt64(lengthUTF8(t_0_V.s)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS v
FROM
  t_1_V AS t_0_V, t_2_Rate AS Rate
WHERE
  (t_0_V.s = Rate.s) ORDER BY k;