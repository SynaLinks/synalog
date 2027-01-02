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

DROP TABLE IF EXISTS synalog_home.Even_ifr1;
CREATE TABLE synalog_home.Even_ifr1 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f4.n AS n
FROM
  t_0_Even_MultBodyAggAux_f4 AS Even_MultBodyAggAux_f4
GROUP BY 1;

-- Interacting with table synalog_home.Even_ifr1

DROP TABLE IF EXISTS synalog_home.Odd_ifr2;
CREATE TABLE synalog_home.Odd_ifr2 ENGINE = Memory AS SELECT
  ((((Even_ifr1.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr1.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr1.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr1.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr1 AS Even_ifr1
WHERE
  (Even_ifr1.n < 100)
GROUP BY 1;

-- Interacting with table synalog_home.Odd_ifr2

DROP TABLE IF EXISTS synalog_home.Even_ifr3;
CREATE TABLE synalog_home.Even_ifr3 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr2 AS Odd_ifr2
    WHERE
      (Odd_ifr2.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f8.n AS n
FROM
  t_0_Even_MultBodyAggAux_f8 AS Even_MultBodyAggAux_f8
GROUP BY 1;

-- Interacting with table synalog_home.Even_ifr3

DROP TABLE IF EXISTS synalog_home.Odd_ifr2;
CREATE TABLE synalog_home.Odd_ifr2 ENGINE = Memory AS SELECT
  ((((Even_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr3 AS Even_ifr3
WHERE
  (Even_ifr3.n < 100)
GROUP BY 1;

-- Interacting with table synalog_home.Odd_ifr2

DROP TABLE IF EXISTS synalog_home.Even_ifr0;
CREATE TABLE synalog_home.Even_ifr0 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f1.n AS n
FROM
  t_0_Even_MultBodyAggAux_f1 AS Even_MultBodyAggAux_f1
GROUP BY 1;

-- Interacting with table synalog_home.Even_ifr0

DROP TABLE IF EXISTS synalog_home.Odd_ifr1;
CREATE TABLE synalog_home.Odd_ifr1 ENGINE = Memory AS SELECT
  ((((Even_ifr0.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr0.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr0.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr0.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr0 AS Even_ifr0
WHERE
  (Even_ifr0.n < 100)
GROUP BY 1;

-- Interacting with table synalog_home.Odd_ifr1

DROP TABLE IF EXISTS synalog_home.Even_ifr2;
CREATE TABLE synalog_home.Even_ifr2 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr1.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr1.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr1.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr1.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr1 AS Odd_ifr1
    WHERE
      (Odd_ifr1.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f5.n AS n
FROM
  t_0_Even_MultBodyAggAux_f5 AS Even_MultBodyAggAux_f5
GROUP BY 1;

-- Interacting with table synalog_home.Even_ifr2

DROP TABLE IF EXISTS synalog_home.Odd_ifr3;
CREATE TABLE synalog_home.Odd_ifr3 ENGINE = Memory AS SELECT
  ((((Even_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr2 AS Even_ifr2
WHERE
  (Even_ifr2.n < 100)
GROUP BY 1;

-- Interacting with table synalog_home.Odd_ifr3

DROP TABLE IF EXISTS synalog_home.Even_ifr2;
CREATE TABLE synalog_home.Even_ifr2 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr3 AS Odd_ifr3
    WHERE
      (Odd_ifr3.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f9.n AS n
FROM
  t_0_Even_MultBodyAggAux_f9 AS Even_MultBodyAggAux_f9
GROUP BY 1;

-- Interacting with table synalog_home.Even_ifr2

DROP TABLE IF EXISTS synalog_home.Even_ifr3;
CREATE TABLE synalog_home.Even_ifr3 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr2 AS Odd_ifr2
    WHERE
      (Odd_ifr2.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f8.n AS n
FROM
  t_0_Even_MultBodyAggAux_f8 AS Even_MultBodyAggAux_f8
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr3;
CREATE TABLE synalog_home.Odd_ifr3 ENGINE = Memory AS SELECT
  ((((Even_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr2 AS Even_ifr2
WHERE
  (Even_ifr2.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr2;
CREATE TABLE synalog_home.Even_ifr2 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr3 AS Odd_ifr3
    WHERE
      (Odd_ifr3.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f9.n AS n
FROM
  t_0_Even_MultBodyAggAux_f9 AS Even_MultBodyAggAux_f9
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr2;
CREATE TABLE synalog_home.Odd_ifr2 ENGINE = Memory AS SELECT
  ((((Even_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr3 AS Even_ifr3
WHERE
  (Even_ifr3.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr3;
CREATE TABLE synalog_home.Even_ifr3 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr2 AS Odd_ifr2
    WHERE
      (Odd_ifr2.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f8.n AS n
FROM
  t_0_Even_MultBodyAggAux_f8 AS Even_MultBodyAggAux_f8
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr3;
CREATE TABLE synalog_home.Odd_ifr3 ENGINE = Memory AS SELECT
  ((((Even_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr2 AS Even_ifr2
WHERE
  (Even_ifr2.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr2;
CREATE TABLE synalog_home.Even_ifr2 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr3 AS Odd_ifr3
    WHERE
      (Odd_ifr3.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f9.n AS n
FROM
  t_0_Even_MultBodyAggAux_f9 AS Even_MultBodyAggAux_f9
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr2;
CREATE TABLE synalog_home.Odd_ifr2 ENGINE = Memory AS SELECT
  ((((Even_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr3 AS Even_ifr3
WHERE
  (Even_ifr3.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr3;
CREATE TABLE synalog_home.Even_ifr3 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr2 AS Odd_ifr2
    WHERE
      (Odd_ifr2.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f8.n AS n
FROM
  t_0_Even_MultBodyAggAux_f8 AS Even_MultBodyAggAux_f8
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr3;
CREATE TABLE synalog_home.Odd_ifr3 ENGINE = Memory AS SELECT
  ((((Even_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr2 AS Even_ifr2
WHERE
  (Even_ifr2.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr2;
CREATE TABLE synalog_home.Even_ifr2 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr3 AS Odd_ifr3
    WHERE
      (Odd_ifr3.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f9.n AS n
FROM
  t_0_Even_MultBodyAggAux_f9 AS Even_MultBodyAggAux_f9
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr2;
CREATE TABLE synalog_home.Odd_ifr2 ENGINE = Memory AS SELECT
  ((((Even_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr3 AS Even_ifr3
WHERE
  (Even_ifr3.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr3;
CREATE TABLE synalog_home.Even_ifr3 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr2 AS Odd_ifr2
    WHERE
      (Odd_ifr2.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f8.n AS n
FROM
  t_0_Even_MultBodyAggAux_f8 AS Even_MultBodyAggAux_f8
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr3;
CREATE TABLE synalog_home.Odd_ifr3 ENGINE = Memory AS SELECT
  ((((Even_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr2 AS Even_ifr2
WHERE
  (Even_ifr2.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr2;
CREATE TABLE synalog_home.Even_ifr2 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr3 AS Odd_ifr3
    WHERE
      (Odd_ifr3.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f9.n AS n
FROM
  t_0_Even_MultBodyAggAux_f9 AS Even_MultBodyAggAux_f9
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr2;
CREATE TABLE synalog_home.Odd_ifr2 ENGINE = Memory AS SELECT
  ((((Even_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr3 AS Even_ifr3
WHERE
  (Even_ifr3.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr3;
CREATE TABLE synalog_home.Even_ifr3 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr2 AS Odd_ifr2
    WHERE
      (Odd_ifr2.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f8.n AS n
FROM
  t_0_Even_MultBodyAggAux_f8 AS Even_MultBodyAggAux_f8
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr3;
CREATE TABLE synalog_home.Odd_ifr3 ENGINE = Memory AS SELECT
  ((((Even_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr2 AS Even_ifr2
WHERE
  (Even_ifr2.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr2;
CREATE TABLE synalog_home.Even_ifr2 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr3 AS Odd_ifr3
    WHERE
      (Odd_ifr3.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f9.n AS n
FROM
  t_0_Even_MultBodyAggAux_f9 AS Even_MultBodyAggAux_f9
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr2;
CREATE TABLE synalog_home.Odd_ifr2 ENGINE = Memory AS SELECT
  ((((Even_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr3 AS Even_ifr3
WHERE
  (Even_ifr3.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr3;
CREATE TABLE synalog_home.Even_ifr3 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr2 AS Odd_ifr2
    WHERE
      (Odd_ifr2.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f8.n AS n
FROM
  t_0_Even_MultBodyAggAux_f8 AS Even_MultBodyAggAux_f8
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr3;
CREATE TABLE synalog_home.Odd_ifr3 ENGINE = Memory AS SELECT
  ((((Even_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr2 AS Even_ifr2
WHERE
  (Even_ifr2.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr2;
CREATE TABLE synalog_home.Even_ifr2 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr3 AS Odd_ifr3
    WHERE
      (Odd_ifr3.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f9.n AS n
FROM
  t_0_Even_MultBodyAggAux_f9 AS Even_MultBodyAggAux_f9
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr2;
CREATE TABLE synalog_home.Odd_ifr2 ENGINE = Memory AS SELECT
  ((((Even_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr3 AS Even_ifr3
WHERE
  (Even_ifr3.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr3;
CREATE TABLE synalog_home.Even_ifr3 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr2 AS Odd_ifr2
    WHERE
      (Odd_ifr2.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f8.n AS n
FROM
  t_0_Even_MultBodyAggAux_f8 AS Even_MultBodyAggAux_f8
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr3;
CREATE TABLE synalog_home.Odd_ifr3 ENGINE = Memory AS SELECT
  ((((Even_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr2 AS Even_ifr2
WHERE
  (Even_ifr2.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr2;
CREATE TABLE synalog_home.Even_ifr2 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr3 AS Odd_ifr3
    WHERE
      (Odd_ifr3.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f9.n AS n
FROM
  t_0_Even_MultBodyAggAux_f9 AS Even_MultBodyAggAux_f9
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr2;
CREATE TABLE synalog_home.Odd_ifr2 ENGINE = Memory AS SELECT
  ((((Even_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr3 AS Even_ifr3
WHERE
  (Even_ifr3.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr3;
CREATE TABLE synalog_home.Even_ifr3 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr2 AS Odd_ifr2
    WHERE
      (Odd_ifr2.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f8.n AS n
FROM
  t_0_Even_MultBodyAggAux_f8 AS Even_MultBodyAggAux_f8
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr3;
CREATE TABLE synalog_home.Odd_ifr3 ENGINE = Memory AS SELECT
  ((((Even_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr2 AS Even_ifr2
WHERE
  (Even_ifr2.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr2;
CREATE TABLE synalog_home.Even_ifr2 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr3 AS Odd_ifr3
    WHERE
      (Odd_ifr3.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f9.n AS n
FROM
  t_0_Even_MultBodyAggAux_f9 AS Even_MultBodyAggAux_f9
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr2;
CREATE TABLE synalog_home.Odd_ifr2 ENGINE = Memory AS SELECT
  ((((Even_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr3 AS Even_ifr3
WHERE
  (Even_ifr3.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr3;
CREATE TABLE synalog_home.Even_ifr3 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr2 AS Odd_ifr2
    WHERE
      (Odd_ifr2.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f8.n AS n
FROM
  t_0_Even_MultBodyAggAux_f8 AS Even_MultBodyAggAux_f8
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr3;
CREATE TABLE synalog_home.Odd_ifr3 ENGINE = Memory AS SELECT
  ((((Even_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr2 AS Even_ifr2
WHERE
  (Even_ifr2.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr2;
CREATE TABLE synalog_home.Even_ifr2 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr3 AS Odd_ifr3
    WHERE
      (Odd_ifr3.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f9.n AS n
FROM
  t_0_Even_MultBodyAggAux_f9 AS Even_MultBodyAggAux_f9
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr2;
CREATE TABLE synalog_home.Odd_ifr2 ENGINE = Memory AS SELECT
  ((((Even_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr3 AS Even_ifr3
WHERE
  (Even_ifr3.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr3;
CREATE TABLE synalog_home.Even_ifr3 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr2 AS Odd_ifr2
    WHERE
      (Odd_ifr2.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f8.n AS n
FROM
  t_0_Even_MultBodyAggAux_f8 AS Even_MultBodyAggAux_f8
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr3;
CREATE TABLE synalog_home.Odd_ifr3 ENGINE = Memory AS SELECT
  ((((Even_ifr2.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr2.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr2.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr2 AS Even_ifr2
WHERE
  (Even_ifr2.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even_ifr2;
CREATE TABLE synalog_home.Even_ifr2 ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr3 AS Odd_ifr3
    WHERE
      (Odd_ifr3.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f9.n AS n
FROM
  t_0_Even_MultBodyAggAux_f9 AS Even_MultBodyAggAux_f9
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Odd_ifr2;
CREATE TABLE synalog_home.Odd_ifr2 ENGINE = Memory AS SELECT
  ((((Even_ifr3.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr3.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr3.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr3 AS Even_ifr3
WHERE
  (Even_ifr3.n < 100)
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Even;
CREATE TABLE synalog_home.Even ENGINE = Memory AS WITH t_0_Even_MultBodyAggAux_f12 AS (SELECT * FROM (
  
    SELECT
      ((((Odd_ifr4.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Odd_ifr4.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Odd_ifr4.n) + (1)) * toInt8(1)) - ((toFloat64(Odd_ifr4.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
    FROM
      synalog_home.Odd_ifr2 AS Odd_ifr4
    WHERE
      (Odd_ifr4.n < 100)
   UNION ALL
  
    SELECT
      0 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f12.n AS n
FROM
  t_0_Even_MultBodyAggAux_f12 AS Even_MultBodyAggAux_f12
GROUP BY 1;

-- Interacting with table synalog_home.Even

DROP TABLE IF EXISTS synalog_home.Odd;
CREATE TABLE synalog_home.Odd ENGINE = Memory AS SELECT
  ((((Even_ifr4.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Even_ifr4.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Even_ifr4.n) + (1)) * toInt8(1)) - ((toFloat64(Even_ifr4.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Even_ifr2 AS Even_ifr4
WHERE
  (Even_ifr4.n < 100)
GROUP BY 1;

-- Interacting with table synalog_home.Odd

WITH t_0_Test_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      Even.n AS t
    FROM
      synalog_home.Even AS Even
   UNION ALL
  
    SELECT
      Odd.n AS t
    FROM
      synalog_home.Odd AS Odd
  
) AS UNUSED_TABLE_NAME  )
SELECT
  MAX(Test_MultBodyAggAux.t) AS t
FROM
  t_0_Test_MultBodyAggAux AS Test_MultBodyAggAux;