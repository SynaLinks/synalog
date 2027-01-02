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
CREATE DATABASE IF NOT EXISTS synalog_home;

DROP TABLE IF EXISTS synalog_home.W;
CREATE TABLE synalog_home.W ENGINE = MergeTree ORDER BY tuple() AS WITH t_0_W_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      x_3 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [0, 1] AS x_3
   UNION ALL
  
    SELECT
      x_5 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [2, 3] AS x_5
   UNION ALL
  
    SELECT
      x_7 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [4, 5] AS x_7
   UNION ALL
  
    SELECT
      x_9 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [6, 7] AS x_9
   UNION ALL
  
    SELECT
      x_11 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [8, 9] AS x_11
   UNION ALL
  
    SELECT
      x_13 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [10, 11] AS x_13
   UNION ALL
  
    SELECT
      x_15 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [12, 13] AS x_15
   UNION ALL
  
    SELECT
      x_17 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [14, 15] AS x_17
   UNION ALL
  
    SELECT
      x_19 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [16, 17] AS x_19
   UNION ALL
  
    SELECT
      x_21 AS x
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [18, 19] AS x_21
  
) AS UNUSED_TABLE_NAME  )
SELECT
  W_MultBodyAggAux.x AS x
FROM
  t_0_W_MultBodyAggAux AS W_MultBodyAggAux
GROUP BY 1;

-- Interacting with table synalog_home.W

SELECT
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.W AS W;