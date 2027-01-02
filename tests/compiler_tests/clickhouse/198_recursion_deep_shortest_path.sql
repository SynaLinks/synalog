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

DROP TABLE IF EXISTS synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.Hop_sn_delta ENGINE = Memory AS WITH t_0_Hop_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Hop_MultBodyAggAux_f2.node AS node,
  Hop_MultBodyAggAux_f2.d AS d
FROM
  t_0_Hop_MultBodyAggAux_f2 AS Hop_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.Hop_sn_delta

DROP TABLE IF EXISTS synalog_home.Hop_sn_t0;
CREATE TABLE synalog_home.Hop_sn_t0 ENGINE = Memory AS SELECT
  Hop_sn_delta.node AS node,
  Hop_sn_delta.d AS d
FROM
  synalog_home.Hop_sn_delta AS Hop_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Hop_sn_t0

DROP TABLE IF EXISTS synalog_home.Hop_sn_t1;
CREATE TABLE synalog_home.Hop_sn_t1 ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_t0.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_t0.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_t0.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_t0.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_t0 AS Hop_sn_t0, t_2_Edge AS Edge
    WHERE
      (Hop_sn_t0.d < 5) AND
      (Edge.a = Hop_sn_t0.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_r1 AS (SELECT
  Hop_MultBodyAggAux_f3.node AS node,
  Hop_MultBodyAggAux_f3.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f3 AS Hop_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  Hop_sn_r1.node AS node,
  Hop_sn_r1.d AS d
FROM
  t_0_Hop_sn_r1 AS Hop_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Hop_sn_t1

DROP TABLE IF EXISTS synalog_home.Hop_sn_t2;
CREATE TABLE synalog_home.Hop_sn_t2 ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_t1.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_t1.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_t1.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_t1.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_t1 AS Hop_sn_t1, t_2_Edge AS Edge
    WHERE
      (Hop_sn_t1.d < 5) AND
      (Edge.a = Hop_sn_t1.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_r2 AS (SELECT
  Hop_MultBodyAggAux_f4.node AS node,
  Hop_MultBodyAggAux_f4.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f4 AS Hop_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  Hop_sn_r2.node AS node,
  Hop_sn_r2.d AS d
FROM
  t_0_Hop_sn_r2 AS Hop_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Hop_sn_t2

DROP TABLE IF EXISTS synalog_home.Hop_sn_t3;
CREATE TABLE synalog_home.Hop_sn_t3 ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_t2.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_t2.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_t2.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_t2.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_t2 AS Hop_sn_t2, t_2_Edge AS Edge
    WHERE
      (Hop_sn_t2.d < 5) AND
      (Edge.a = Hop_sn_t2.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_r3 AS (SELECT
  Hop_MultBodyAggAux_f5.node AS node,
  Hop_MultBodyAggAux_f5.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f5 AS Hop_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  Hop_sn_r3.node AS node,
  Hop_sn_r3.d AS d
FROM
  t_0_Hop_sn_r3 AS Hop_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Hop_sn_t3

DROP TABLE IF EXISTS synalog_home.Hop_sn_t4;
CREATE TABLE synalog_home.Hop_sn_t4 ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_t3.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_t3.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_t3.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_t3.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_t3 AS Hop_sn_t3, t_2_Edge AS Edge
    WHERE
      (Hop_sn_t3.d < 5) AND
      (Edge.a = Hop_sn_t3.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_r4 AS (SELECT
  Hop_MultBodyAggAux_f6.node AS node,
  Hop_MultBodyAggAux_f6.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f6 AS Hop_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  Hop_sn_r4.node AS node,
  Hop_sn_r4.d AS d
FROM
  t_0_Hop_sn_r4 AS Hop_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Hop_sn_t4

DROP TABLE IF EXISTS synalog_home.Hop_sn_t5;
CREATE TABLE synalog_home.Hop_sn_t5 ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_t4.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_t4.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_t4.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_t4.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_t4 AS Hop_sn_t4, t_2_Edge AS Edge
    WHERE
      (Hop_sn_t4.d < 5) AND
      (Edge.a = Hop_sn_t4.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_r5 AS (SELECT
  Hop_MultBodyAggAux_f7.node AS node,
  Hop_MultBodyAggAux_f7.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f7 AS Hop_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  Hop_sn_r5.node AS node,
  Hop_sn_r5.d AS d
FROM
  t_0_Hop_sn_r5 AS Hop_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Hop_sn_t5

DROP TABLE IF EXISTS synalog_home.Hop_sn_full;
CREATE TABLE synalog_home.Hop_sn_full ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      Hop_sn_delta.node AS node,
      Hop_sn_delta.d AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta
   UNION ALL
  
    SELECT
      Hop_sn_t1.node AS node,
      Hop_sn_t1.d AS d
    FROM
      synalog_home.Hop_sn_t1 AS Hop_sn_t1
   UNION ALL
  
    SELECT
      Hop_sn_t2.node AS node,
      Hop_sn_t2.d AS d
    FROM
      synalog_home.Hop_sn_t2 AS Hop_sn_t2
   UNION ALL
  
    SELECT
      Hop_sn_t3.node AS node,
      Hop_sn_t3.d AS d
    FROM
      synalog_home.Hop_sn_t3 AS Hop_sn_t3
   UNION ALL
  
    SELECT
      Hop_sn_t4.node AS node,
      Hop_sn_t4.d AS d
    FROM
      synalog_home.Hop_sn_t4 AS Hop_sn_t4
   UNION ALL
  
    SELECT
      Hop_sn_t5.node AS node,
      Hop_sn_t5.d AS d
    FROM
      synalog_home.Hop_sn_t5 AS Hop_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.Hop_sn_full

DROP TABLE IF EXISTS synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.Hop_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_delta.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_delta.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Hop_sn_step.node AS node,
  Hop_sn_step.d AS d
FROM
  t_0_Hop_sn_step AS Hop_sn_step
WHERE
  NOT ((if(toTypeName(Hop_sn_step.node) LIKE '%Float%' AND CAST(Hop_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.node AS Nullable(String))), if(toTypeName(Hop_sn_step.d) LIKE '%Float%' AND CAST(Hop_sn_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.Hop_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_new.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_new.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Hop_sn_back_step.node AS node,
  Hop_sn_back_step.d AS d
FROM
  t_0_Hop_sn_back_step AS Hop_sn_back_step
WHERE
  NOT ((if(toTypeName(Hop_sn_back_step.node) LIKE '%Float%' AND CAST(Hop_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.node AS Nullable(String))), if(toTypeName(Hop_sn_back_step.d) LIKE '%Float%' AND CAST(Hop_sn_back_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.Hop_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_delta.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_delta.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Hop_sn_step.node AS node,
  Hop_sn_step.d AS d
FROM
  t_0_Hop_sn_step AS Hop_sn_step
WHERE
  NOT ((if(toTypeName(Hop_sn_step.node) LIKE '%Float%' AND CAST(Hop_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.node AS Nullable(String))), if(toTypeName(Hop_sn_step.d) LIKE '%Float%' AND CAST(Hop_sn_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.Hop_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_new.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_new.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Hop_sn_back_step.node AS node,
  Hop_sn_back_step.d AS d
FROM
  t_0_Hop_sn_back_step AS Hop_sn_back_step
WHERE
  NOT ((if(toTypeName(Hop_sn_back_step.node) LIKE '%Float%' AND CAST(Hop_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.node AS Nullable(String))), if(toTypeName(Hop_sn_back_step.d) LIKE '%Float%' AND CAST(Hop_sn_back_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.Hop_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_delta.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_delta.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Hop_sn_step.node AS node,
  Hop_sn_step.d AS d
FROM
  t_0_Hop_sn_step AS Hop_sn_step
WHERE
  NOT ((if(toTypeName(Hop_sn_step.node) LIKE '%Float%' AND CAST(Hop_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.node AS Nullable(String))), if(toTypeName(Hop_sn_step.d) LIKE '%Float%' AND CAST(Hop_sn_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.Hop_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_new.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_new.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Hop_sn_back_step.node AS node,
  Hop_sn_back_step.d AS d
FROM
  t_0_Hop_sn_back_step AS Hop_sn_back_step
WHERE
  NOT ((if(toTypeName(Hop_sn_back_step.node) LIKE '%Float%' AND CAST(Hop_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.node AS Nullable(String))), if(toTypeName(Hop_sn_back_step.d) LIKE '%Float%' AND CAST(Hop_sn_back_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.Hop_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_delta.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_delta.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Hop_sn_step.node AS node,
  Hop_sn_step.d AS d
FROM
  t_0_Hop_sn_step AS Hop_sn_step
WHERE
  NOT ((if(toTypeName(Hop_sn_step.node) LIKE '%Float%' AND CAST(Hop_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.node AS Nullable(String))), if(toTypeName(Hop_sn_step.d) LIKE '%Float%' AND CAST(Hop_sn_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.Hop_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_new.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_new.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Hop_sn_back_step.node AS node,
  Hop_sn_back_step.d AS d
FROM
  t_0_Hop_sn_back_step AS Hop_sn_back_step
WHERE
  NOT ((if(toTypeName(Hop_sn_back_step.node) LIKE '%Float%' AND CAST(Hop_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.node AS Nullable(String))), if(toTypeName(Hop_sn_back_step.d) LIKE '%Float%' AND CAST(Hop_sn_back_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.Hop_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_delta.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_delta.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Hop_sn_step.node AS node,
  Hop_sn_step.d AS d
FROM
  t_0_Hop_sn_step AS Hop_sn_step
WHERE
  NOT ((if(toTypeName(Hop_sn_step.node) LIKE '%Float%' AND CAST(Hop_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.node AS Nullable(String))), if(toTypeName(Hop_sn_step.d) LIKE '%Float%' AND CAST(Hop_sn_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.Hop_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_new.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_new.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Hop_sn_back_step.node AS node,
  Hop_sn_back_step.d AS d
FROM
  t_0_Hop_sn_back_step AS Hop_sn_back_step
WHERE
  NOT ((if(toTypeName(Hop_sn_back_step.node) LIKE '%Float%' AND CAST(Hop_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.node AS Nullable(String))), if(toTypeName(Hop_sn_back_step.d) LIKE '%Float%' AND CAST(Hop_sn_back_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.Hop_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_delta.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_delta.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Hop_sn_step.node AS node,
  Hop_sn_step.d AS d
FROM
  t_0_Hop_sn_step AS Hop_sn_step
WHERE
  NOT ((if(toTypeName(Hop_sn_step.node) LIKE '%Float%' AND CAST(Hop_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.node AS Nullable(String))), if(toTypeName(Hop_sn_step.d) LIKE '%Float%' AND CAST(Hop_sn_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.Hop_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_new.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_new.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Hop_sn_back_step.node AS node,
  Hop_sn_back_step.d AS d
FROM
  t_0_Hop_sn_back_step AS Hop_sn_back_step
WHERE
  NOT ((if(toTypeName(Hop_sn_back_step.node) LIKE '%Float%' AND CAST(Hop_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.node AS Nullable(String))), if(toTypeName(Hop_sn_back_step.d) LIKE '%Float%' AND CAST(Hop_sn_back_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.Hop_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_delta.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_delta.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Hop_sn_step.node AS node,
  Hop_sn_step.d AS d
FROM
  t_0_Hop_sn_step AS Hop_sn_step
WHERE
  NOT ((if(toTypeName(Hop_sn_step.node) LIKE '%Float%' AND CAST(Hop_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.node AS Nullable(String))), if(toTypeName(Hop_sn_step.d) LIKE '%Float%' AND CAST(Hop_sn_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.Hop_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_new.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_new.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Hop_sn_back_step.node AS node,
  Hop_sn_back_step.d AS d
FROM
  t_0_Hop_sn_back_step AS Hop_sn_back_step
WHERE
  NOT ((if(toTypeName(Hop_sn_back_step.node) LIKE '%Float%' AND CAST(Hop_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.node AS Nullable(String))), if(toTypeName(Hop_sn_back_step.d) LIKE '%Float%' AND CAST(Hop_sn_back_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.Hop_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_delta.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_delta.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Hop_sn_step.node AS node,
  Hop_sn_step.d AS d
FROM
  t_0_Hop_sn_step AS Hop_sn_step
WHERE
  NOT ((if(toTypeName(Hop_sn_step.node) LIKE '%Float%' AND CAST(Hop_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.node AS Nullable(String))), if(toTypeName(Hop_sn_step.d) LIKE '%Float%' AND CAST(Hop_sn_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.Hop_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_new.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_new.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Hop_sn_back_step.node AS node,
  Hop_sn_back_step.d AS d
FROM
  t_0_Hop_sn_back_step AS Hop_sn_back_step
WHERE
  NOT ((if(toTypeName(Hop_sn_back_step.node) LIKE '%Float%' AND CAST(Hop_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.node AS Nullable(String))), if(toTypeName(Hop_sn_back_step.d) LIKE '%Float%' AND CAST(Hop_sn_back_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.Hop_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_delta.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_delta.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Hop_sn_step.node AS node,
  Hop_sn_step.d AS d
FROM
  t_0_Hop_sn_step AS Hop_sn_step
WHERE
  NOT ((if(toTypeName(Hop_sn_step.node) LIKE '%Float%' AND CAST(Hop_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.node AS Nullable(String))), if(toTypeName(Hop_sn_step.d) LIKE '%Float%' AND CAST(Hop_sn_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.Hop_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_new.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_new.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Hop_sn_back_step.node AS node,
  Hop_sn_back_step.d AS d
FROM
  t_0_Hop_sn_back_step AS Hop_sn_back_step
WHERE
  NOT ((if(toTypeName(Hop_sn_back_step.node) LIKE '%Float%' AND CAST(Hop_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.node AS Nullable(String))), if(toTypeName(Hop_sn_back_step.d) LIKE '%Float%' AND CAST(Hop_sn_back_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.Hop_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_delta.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_delta.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Hop_sn_step.node AS node,
  Hop_sn_step.d AS d
FROM
  t_0_Hop_sn_step AS Hop_sn_step
WHERE
  NOT ((if(toTypeName(Hop_sn_step.node) LIKE '%Float%' AND CAST(Hop_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.node AS Nullable(String))), if(toTypeName(Hop_sn_step.d) LIKE '%Float%' AND CAST(Hop_sn_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.Hop_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_new.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_new.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Hop_sn_back_step.node AS node,
  Hop_sn_back_step.d AS d
FROM
  t_0_Hop_sn_back_step AS Hop_sn_back_step
WHERE
  NOT ((if(toTypeName(Hop_sn_back_step.node) LIKE '%Float%' AND CAST(Hop_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.node AS Nullable(String))), if(toTypeName(Hop_sn_back_step.d) LIKE '%Float%' AND CAST(Hop_sn_back_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.Hop_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_delta.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_delta.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Hop_sn_step.node AS node,
  Hop_sn_step.d AS d
FROM
  t_0_Hop_sn_step AS Hop_sn_step
WHERE
  NOT ((if(toTypeName(Hop_sn_step.node) LIKE '%Float%' AND CAST(Hop_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.node AS Nullable(String))), if(toTypeName(Hop_sn_step.d) LIKE '%Float%' AND CAST(Hop_sn_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.Hop_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_new.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_new.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Hop_sn_back_step.node AS node,
  Hop_sn_back_step.d AS d
FROM
  t_0_Hop_sn_back_step AS Hop_sn_back_step
WHERE
  NOT ((if(toTypeName(Hop_sn_back_step.node) LIKE '%Float%' AND CAST(Hop_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.node AS Nullable(String))), if(toTypeName(Hop_sn_back_step.d) LIKE '%Float%' AND CAST(Hop_sn_back_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.Hop_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_delta.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_delta.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Hop_sn_step.node AS node,
  Hop_sn_step.d AS d
FROM
  t_0_Hop_sn_step AS Hop_sn_step
WHERE
  NOT ((if(toTypeName(Hop_sn_step.node) LIKE '%Float%' AND CAST(Hop_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.node AS Nullable(String))), if(toTypeName(Hop_sn_step.d) LIKE '%Float%' AND CAST(Hop_sn_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.Hop_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_new.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_new.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_new.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Hop_sn_back_step.node AS node,
  Hop_sn_back_step.d AS d
FROM
  t_0_Hop_sn_back_step AS Hop_sn_back_step
WHERE
  NOT ((if(toTypeName(Hop_sn_back_step.node) LIKE '%Float%' AND CAST(Hop_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.node AS Nullable(String))), if(toTypeName(Hop_sn_back_step.d) LIKE '%Float%' AND CAST(Hop_sn_back_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_back_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.Hop_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((((Hop_sn_delta.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Hop_sn_delta.d) + (1)) * toInt8(1)) - ((toFloat64(Hop_sn_delta.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
    FROM
      synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Hop_sn_step.node AS node,
  Hop_sn_step.d AS d
FROM
  t_0_Hop_sn_step AS Hop_sn_step
WHERE
  NOT ((if(toTypeName(Hop_sn_step.node) LIKE '%Float%' AND CAST(Hop_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.node AS Nullable(String))), if(toTypeName(Hop_sn_step.d) LIKE '%Float%' AND CAST(Hop_sn_step.d AS Nullable(String)) = '-0', '0', CAST(Hop_sn_step.d AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Hop_sn_full.node AS synalog_k0,
    Hop_sn_full.d AS synalog_k1
  FROM
    synalog_home.Hop_sn_full AS Hop_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Hop_sn_full SELECT * FROM synalog_home.Hop_sn_new;

SELECT
  Hop_sn_full.node AS node,
  MIN(Hop_sn_full.d) AS d
FROM
  synalog_home.Hop_sn_full AS Hop_sn_full
GROUP BY 1 ORDER BY node;