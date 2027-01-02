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

WITH t_0_S AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'oslo' AS shop,
      '2026-01-03' AS day,
      'tea' AS product,
      2 AS qty,
      3.5 AS price
   UNION ALL
  
    SELECT
      2 AS id,
      'oslo' AS shop,
      '2026-01-17' AS day,
      'cake' AS product,
      null AS qty,
      4.0 AS price
   UNION ALL
  
    SELECT
      3 AS id,
      'rome' AS shop,
      '2026-02-02' AS day,
      'tea' AS product,
      5 AS qty,
      3.0 AS price
   UNION ALL
  
    SELECT
      4 AS id,
      'rome' AS shop,
      '2026-02-11' AS day,
      'coffee' AS product,
      1 AS qty,
      2.5 AS price
   UNION ALL
  
    SELECT
      5 AS id,
      'rome' AS shop,
      '2026-03-09' AS day,
      'cake' AS product,
      3 AS qty,
      4.5 AS price
   UNION ALL
  
    SELECT
      6 AS id,
      'lima' AS shop,
      '2026-03-21' AS day,
      'coffee' AS product,
      4 AS qty,
      2.0 AS price
   UNION ALL
  
    SELECT
      7 AS id,
      'lima' AS shop,
      '2026-01-30' AS day,
      'tea' AS product,
      null AS qty,
      3.25 AS price
   UNION ALL
  
    SELECT
      8 AS id,
      'oslo' AS shop,
      '2026-03-02' AS day,
      'coffee' AS product,
      6 AS qty,
      2.75 AS price
   UNION ALL
  
    SELECT
      9 AS id,
      'lima' AS shop,
      '2026-02-14' AS day,
      'cake' AS product,
      2 AS qty,
      5.0 AS price
  
) AS UNUSED_TABLE_NAME  )
SELECT
  S.shop AS shop,
  (((SUM(CASE WHEN (S.price >= 3.0) THEN 1 ELSE 0 END)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(CASE WHEN (S.price >= 3.0) THEN 1 ELSE 0 END)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(CASE WHEN (S.price >= 3.0) THEN 1 ELSE 0 END)) * toInt8(1)) - (SUM(toFloat64(CASE WHEN (S.price >= 3.0) THEN 1 ELSE 0 END)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS high,
  (((SUM(CASE WHEN (S.price < 3.0) THEN 1 ELSE 0 END)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(CASE WHEN (S.price < 3.0) THEN 1 ELSE 0 END)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(CASE WHEN (S.price < 3.0) THEN 1 ELSE 0 END)) * toInt8(1)) - (SUM(toFloat64(CASE WHEN (S.price < 3.0) THEN 1 ELSE 0 END)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS low
FROM
  t_0_S AS S
GROUP BY 1 ORDER BY shop, high, low;