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

DROP TABLE IF EXISTS synalog_home.QuarterTotals;
CREATE TABLE synalog_home.QuarterTotals ENGINE = MergeTree ORDER BY tuple() AS WITH t_0_Sales AS (SELECT * FROM (
  
    SELECT
      'Q1' AS col0,
      'North' AS col1,
      100 AS col2
   UNION ALL
  
    SELECT
      'Q1' AS col0,
      'South' AS col1,
      150 AS col2
   UNION ALL
  
    SELECT
      'Q2' AS col0,
      'North' AS col1,
      120 AS col2
   UNION ALL
  
    SELECT
      'Q2' AS col0,
      'South' AS col1,
      180 AS col2
   UNION ALL
  
    SELECT
      'Q3' AS col0,
      'North' AS col1,
      110 AS col2
   UNION ALL
  
    SELECT
      'Q3' AS col0,
      'South' AS col1,
      160 AS col2
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Sales.col0 AS col0,
  (((SUM(Sales.col2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(Sales.col2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(Sales.col2)) * toInt8(1)) - (SUM(toFloat64(Sales.col2)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS total
FROM
  t_0_Sales AS Sales
GROUP BY 1;

-- Interacting with table synalog_home.QuarterTotals

SELECT
  QuarterTotals.col0 AS quarter,
  QuarterTotals.total AS total
FROM
  synalog_home.QuarterTotals AS QuarterTotals ORDER BY quarter;