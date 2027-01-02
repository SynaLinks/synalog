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

DROP TABLE IF EXISTS synalog_home.Dist_ifr0;
CREATE TABLE synalog_home.Dist_ifr0 ENGINE = Memory AS WITH t_0_Dist_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS n,
      0 AS d
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Dist_MultBodyAggAux_f1.n AS n,
  MIN(Dist_MultBodyAggAux_f1.d) AS d
FROM
  t_0_Dist_MultBodyAggAux_f1 AS Dist_MultBodyAggAux_f1
GROUP BY 1;

-- Interacting with table synalog_home.Dist_ifr0

DROP TABLE IF EXISTS synalog_home.Dist_ifr1;
CREATE TABLE synalog_home.Dist_ifr1 ENGINE = Memory AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'a' AS a,
      'd' AS b
   UNION ALL
  
    SELECT
      'd' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Dist_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      'a' AS n,
      0 AS d
   UNION ALL
  
    SELECT
      E.b AS n,
      ((((Dist_ifr0.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Dist_ifr0.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Dist_ifr0.d) + (1)) * toInt8(1)) - ((toFloat64(Dist_ifr0.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Dist_ifr0 AS Dist_ifr0, t_1_E AS E
    WHERE
      (E.a = Dist_ifr0.n)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Dist_MultBodyAggAux_f2.n AS n,
  MIN(Dist_MultBodyAggAux_f2.d) AS d
FROM
  t_0_Dist_MultBodyAggAux_f2 AS Dist_MultBodyAggAux_f2
GROUP BY 1;

-- Interacting with table synalog_home.Dist_ifr1

DROP TABLE IF EXISTS synalog_home.Dist_ifr2;
CREATE TABLE synalog_home.Dist_ifr2 ENGINE = Memory AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'a' AS a,
      'd' AS b
   UNION ALL
  
    SELECT
      'd' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Dist_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      'a' AS n,
      0 AS d
   UNION ALL
  
    SELECT
      E.b AS n,
      ((((Dist_ifr1.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Dist_ifr1.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Dist_ifr1.d) + (1)) * toInt8(1)) - ((toFloat64(Dist_ifr1.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Dist_ifr1 AS Dist_ifr1, t_1_E AS E
    WHERE
      (E.a = Dist_ifr1.n)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Dist_MultBodyAggAux_f3.n AS n,
  MIN(Dist_MultBodyAggAux_f3.d) AS d
FROM
  t_0_Dist_MultBodyAggAux_f3 AS Dist_MultBodyAggAux_f3
GROUP BY 1;

-- Interacting with table synalog_home.Dist_ifr2

DROP TABLE IF EXISTS synalog_home.Dist_ifr1;
CREATE TABLE synalog_home.Dist_ifr1 ENGINE = Memory AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'a' AS a,
      'd' AS b
   UNION ALL
  
    SELECT
      'd' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Dist_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      'a' AS n,
      0 AS d
   UNION ALL
  
    SELECT
      E.b AS n,
      ((((Dist_ifr2.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Dist_ifr2.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Dist_ifr2.d) + (1)) * toInt8(1)) - ((toFloat64(Dist_ifr2.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Dist_ifr2 AS Dist_ifr2, t_1_E AS E
    WHERE
      (E.a = Dist_ifr2.n)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Dist_MultBodyAggAux_f4.n AS n,
  MIN(Dist_MultBodyAggAux_f4.d) AS d
FROM
  t_0_Dist_MultBodyAggAux_f4 AS Dist_MultBodyAggAux_f4
GROUP BY 1;

-- Interacting with table synalog_home.Dist_ifr1

DROP TABLE IF EXISTS synalog_home.Dist_ifr2;
CREATE TABLE synalog_home.Dist_ifr2 ENGINE = Memory AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'a' AS a,
      'd' AS b
   UNION ALL
  
    SELECT
      'd' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Dist_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      'a' AS n,
      0 AS d
   UNION ALL
  
    SELECT
      E.b AS n,
      ((((Dist_ifr1.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Dist_ifr1.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Dist_ifr1.d) + (1)) * toInt8(1)) - ((toFloat64(Dist_ifr1.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Dist_ifr1 AS Dist_ifr1, t_1_E AS E
    WHERE
      (E.a = Dist_ifr1.n)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Dist_MultBodyAggAux_f3.n AS n,
  MIN(Dist_MultBodyAggAux_f3.d) AS d
FROM
  t_0_Dist_MultBodyAggAux_f3 AS Dist_MultBodyAggAux_f3
GROUP BY 1;

DROP TABLE IF EXISTS synalog_home.Dist_ifr1;
CREATE TABLE synalog_home.Dist_ifr1 ENGINE = Memory AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'a' AS a,
      'd' AS b
   UNION ALL
  
    SELECT
      'd' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Dist_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      'a' AS n,
      0 AS d
   UNION ALL
  
    SELECT
      E.b AS n,
      ((((Dist_ifr2.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Dist_ifr2.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Dist_ifr2.d) + (1)) * toInt8(1)) - ((toFloat64(Dist_ifr2.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Dist_ifr2 AS Dist_ifr2, t_1_E AS E
    WHERE
      (E.a = Dist_ifr2.n)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Dist_MultBodyAggAux_f4.n AS n,
  MIN(Dist_MultBodyAggAux_f4.d) AS d
FROM
  t_0_Dist_MultBodyAggAux_f4 AS Dist_MultBodyAggAux_f4
GROUP BY 1;

WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'a' AS a,
      'd' AS b
   UNION ALL
  
    SELECT
      'd' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Dist_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      'a' AS n,
      0 AS d
   UNION ALL
  
    SELECT
      E.b AS n,
      ((((Dist_ifr3.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Dist_ifr3.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Dist_ifr3.d) + (1)) * toInt8(1)) - ((toFloat64(Dist_ifr3.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Dist_ifr1 AS Dist_ifr3, t_1_E AS E
    WHERE
      (E.a = Dist_ifr3.n)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Dist_MultBodyAggAux_f5.n AS n,
  MIN(Dist_MultBodyAggAux_f5.d) AS d
FROM
  t_0_Dist_MultBodyAggAux_f5 AS Dist_MultBodyAggAux_f5
GROUP BY 1 ORDER BY n;