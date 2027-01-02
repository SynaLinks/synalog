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

WITH t_3_Ship AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'acme' AS client,
      'paris' AS src,
      'lyon' AS dst,
      12 AS kg,
      'dhl' AS carrier
   UNION ALL
  
    SELECT
      2 AS id,
      'acme' AS client,
      'lyon' AS src,
      'nice' AS dst,
      5 AS kg,
      'ups' AS carrier
   UNION ALL
  
    SELECT
      3 AS id,
      'bolt' AS client,
      'paris' AS src,
      'nice' AS dst,
      30 AS kg,
      'dhl' AS carrier
   UNION ALL
  
    SELECT
      4 AS id,
      'bolt' AS client,
      'nice' AS src,
      'rome' AS dst,
      8 AS kg,
      'fedex' AS carrier
   UNION ALL
  
    SELECT
      5 AS id,
      'cora' AS client,
      'rome' AS src,
      'milan' AS dst,
      14 AS kg,
      'ups' AS carrier
   UNION ALL
  
    SELECT
      6 AS id,
      'cora' AS client,
      'milan' AS src,
      'paris' AS dst,
      3 AS kg,
      'dhl' AS carrier
   UNION ALL
  
    SELECT
      7 AS id,
      'acme' AS client,
      'paris' AS src,
      'rome' AS dst,
      22 AS kg,
      'fedex' AS carrier
   UNION ALL
  
    SELECT
      8 AS id,
      'dune' AS client,
      'lyon' AS src,
      'paris' AS dst,
      9 AS kg,
      'ups' AS carrier
   UNION ALL
  
    SELECT
      9 AS id,
      'dune' AS client,
      'nice' AS src,
      'lyon' AS dst,
      11 AS kg,
      'dhl' AS carrier
  
) AS UNUSED_TABLE_NAME  ),
t_2_H AS (SELECT
  (((SUM(Ship.kg)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(Ship.kg)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(Ship.kg)) * toInt8(1)) - (SUM(toFloat64(Ship.kg)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_3_Ship AS Ship
WHERE
  (Ship.kg > 10)),
t_4_L AS (SELECT
  (((SUM(t_5_Ship.kg)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(t_5_Ship.kg)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(t_5_Ship.kg)) * toInt8(1)) - (SUM(toFloat64(t_5_Ship.kg)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_3_Ship AS t_5_Ship
WHERE
  (t_5_Ship.kg <= 10))
SELECT
  t_0_H.t AS h,
  t_1_L.t AS l
FROM
  t_2_H AS t_0_H, t_4_L AS t_1_L;