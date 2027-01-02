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

DROP TABLE IF EXISTS synalog_home.Paint;
CREATE TABLE synalog_home.Paint ENGINE = Memory AS WITH t_0_Region AS (SELECT * FROM (
  
    SELECT
      'north' AS name
   UNION ALL
  
    SELECT
      'center' AS name
   UNION ALL
  
    SELECT
      'south' AS name
  
) AS UNUSED_TABLE_NAME  ),
t_1_Color AS (SELECT * FROM (
  
    SELECT
      'red' AS name
   UNION ALL
  
    SELECT
      'green' AS name
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Region.name AS region,
  Color.name AS color
FROM
  t_0_Region AS Region, t_1_Color AS Color;

-- Interacting with table synalog_home.Paint

SELECT
  Paint.region AS region,
  Paint.color AS color
FROM
  synalog_home.Paint AS Paint ORDER BY region, color;