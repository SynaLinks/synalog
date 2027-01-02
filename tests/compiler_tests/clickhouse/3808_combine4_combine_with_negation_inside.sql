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

WITH t_0_O AS (SELECT * FROM (
  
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
  (SELECT
  (((SUM(O.amt)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(O.amt)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(O.amt)) * toInt8(1)) - (SUM(toFloat64(O.amt)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS synalog_value
FROM
  t_0_O AS O
WHERE
  NOT (O.c IS NOT NULL AND if(toTypeName(O.c) LIKE '%Float%' AND CAST(O.c AS Nullable(String)) = '-0', '0', CAST(O.c AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    'ann' AS synalog_k0
  FROM
    (SELECT 'singleton' as s) as unused_singleton
  GROUP BY 1) AS synalog_m))) AS t;