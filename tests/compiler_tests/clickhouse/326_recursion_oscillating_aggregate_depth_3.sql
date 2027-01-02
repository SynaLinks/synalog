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

DROP TABLE IF EXISTS synalog_home.C_fr0;
CREATE TABLE synalog_home.C_fr0 ENGINE = Memory AS WITH t_0_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      1 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  MAX(C_MultBodyAggAux_f1.n) AS n
FROM
  t_0_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1;

-- Interacting with table synalog_home.C_fr0

DROP TABLE IF EXISTS synalog_home.C_fr1;
CREATE TABLE synalog_home.C_fr1 ENGINE = Memory AS WITH t_0_C_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      ((((C_fr0.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_fr0.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_fr0.n) + (1)) * toInt8(1)) - ((toFloat64(C_fr0.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.C_fr0 AS C_fr0
    WHERE
      (C_fr0.n < 3)
   UNION ALL
  
    SELECT
      1 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  MAX(C_MultBodyAggAux_f2.n) AS n
FROM
  t_0_C_MultBodyAggAux_f2 AS C_MultBodyAggAux_f2;

-- Interacting with table synalog_home.C_fr1

DROP TABLE IF EXISTS synalog_home.C_fr2;
CREATE TABLE synalog_home.C_fr2 ENGINE = Memory AS WITH t_0_C_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      ((((C_fr1.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_fr1.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_fr1.n) + (1)) * toInt8(1)) - ((toFloat64(C_fr1.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.C_fr1 AS C_fr1
    WHERE
      (C_fr1.n < 3)
   UNION ALL
  
    SELECT
      1 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  MAX(C_MultBodyAggAux_f3.n) AS n
FROM
  t_0_C_MultBodyAggAux_f3 AS C_MultBodyAggAux_f3;

-- Interacting with table synalog_home.C_fr2

WITH t_0_C_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      ((((C_fr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_fr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_fr2.n) + (1)) * toInt8(1)) - ((toFloat64(C_fr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.C_fr2 AS C_fr2
    WHERE
      (C_fr2.n < 3)
   UNION ALL
  
    SELECT
      1 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  MAX(C_MultBodyAggAux_f4.n) AS n
FROM
  t_0_C_MultBodyAggAux_f4 AS C_MultBodyAggAux_f4;