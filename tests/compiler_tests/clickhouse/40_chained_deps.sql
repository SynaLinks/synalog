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

DROP TABLE IF EXISTS synalog_home.Filtered;
CREATE TABLE synalog_home.Filtered ENGINE = Memory AS WITH t_0_RawData AS (SELECT * FROM (
  
    SELECT
      1 AS col0,
      10 AS col1
   UNION ALL
  
    SELECT
      2 AS col0,
      20 AS col1
   UNION ALL
  
    SELECT
      3 AS col0,
      30 AS col1
   UNION ALL
  
    SELECT
      4 AS col0,
      40 AS col1
   UNION ALL
  
    SELECT
      5 AS col0,
      50 AS col1
  
) AS UNUSED_TABLE_NAME  )
SELECT
  RawData.col0 AS col0,
  RawData.col1 AS col1
FROM
  t_0_RawData AS RawData
WHERE
  (RawData.col1 > 15);

-- Interacting with table synalog_home.Filtered

DROP TABLE IF EXISTS synalog_home.Aggregated;
CREATE TABLE synalog_home.Aggregated ENGINE = Memory AS SELECT
  (((SUM(((((Filtered.col1) * (2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Filtered.col1) * (2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Filtered.col1) * (2)) * toInt8(1)) - ((toFloat64(Filtered.col1)) * (toFloat64(2)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(((((Filtered.col1) * (2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Filtered.col1) * (2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Filtered.col1) * (2)) * toInt8(1)) - ((toFloat64(Filtered.col1)) * (toFloat64(2)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(((((Filtered.col1) * (2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Filtered.col1) * (2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Filtered.col1) * (2)) * toInt8(1)) - ((toFloat64(Filtered.col1)) * (toFloat64(2)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) - (SUM(toFloat64(((((Filtered.col1) * (2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Filtered.col1) * (2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Filtered.col1) * (2)) * toInt8(1)) - ((toFloat64(Filtered.col1)) * (toFloat64(2)))) > 4.6e18, 0), 'integer overflow') /* overflow */))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS total,
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS count
FROM
  synalog_home.Filtered AS Filtered;

-- Interacting with table synalog_home.Aggregated

SELECT
  Aggregated.total AS total,
  Aggregated.count AS count,
  (toFloat64(Aggregated.total) / NULLIF(Aggregated.count, 0)) AS avg
FROM
  synalog_home.Aggregated AS Aggregated ORDER BY total;