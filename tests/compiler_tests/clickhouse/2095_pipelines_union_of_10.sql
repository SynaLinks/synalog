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

WITH t_1_W_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      x_4 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [0, 1] AS x_4
   UNION ALL
  
    SELECT
      x_6 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [2, 3] AS x_6
   UNION ALL
  
    SELECT
      x_8 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [4, 5] AS x_8
   UNION ALL
  
    SELECT
      x_10 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [6, 7] AS x_10
   UNION ALL
  
    SELECT
      x_12 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [8, 9] AS x_12
   UNION ALL
  
    SELECT
      x_14 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [10, 11] AS x_14
   UNION ALL
  
    SELECT
      x_16 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [12, 13] AS x_16
   UNION ALL
  
    SELECT
      x_18 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [14, 15] AS x_18
   UNION ALL
  
    SELECT
      x_20 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [16, 17] AS x_20
   UNION ALL
  
    SELECT
      x_22 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [18, 19] AS x_22
  
) AS UNUSED_TABLE_NAME  ),
t_0_W AS (SELECT
  W_MultBodyAggAux.x AS x
FROM
  t_1_W_MultBodyAggAux AS W_MultBodyAggAux
GROUP BY 1)
SELECT
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  t_0_W AS W;