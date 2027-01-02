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

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_0_Reach_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Reach_MultBodyAggAux_f2.node AS node,
  Reach_MultBodyAggAux_f2.hops AS hops
FROM
  t_0_Reach_MultBodyAggAux_f2 AS Reach_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.Reach_sn_delta

DROP TABLE IF EXISTS synalog_home.Reach_sn_t0;
CREATE TABLE synalog_home.Reach_sn_t0 ENGINE = Memory AS SELECT
  Reach_sn_delta.node AS node,
  Reach_sn_delta.hops AS hops
FROM
  synalog_home.Reach_sn_delta AS Reach_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Reach_sn_t0

DROP TABLE IF EXISTS synalog_home.Reach_sn_t1;
CREATE TABLE synalog_home.Reach_sn_t1 ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_t0.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_t0.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_t0.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_t0.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_t0 AS Reach_sn_t0, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_t0.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r1 AS (SELECT
  Reach_MultBodyAggAux_f3.node AS node,
  Reach_MultBodyAggAux_f3.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f3 AS Reach_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  Reach_sn_r1.node AS node,
  Reach_sn_r1.hops AS hops
FROM
  t_0_Reach_sn_r1 AS Reach_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Reach_sn_t1

DROP TABLE IF EXISTS synalog_home.Reach_sn_t2;
CREATE TABLE synalog_home.Reach_sn_t2 ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_t1.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_t1.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_t1.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_t1.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_t1 AS Reach_sn_t1, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_t1.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r2 AS (SELECT
  Reach_MultBodyAggAux_f4.node AS node,
  Reach_MultBodyAggAux_f4.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f4 AS Reach_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  Reach_sn_r2.node AS node,
  Reach_sn_r2.hops AS hops
FROM
  t_0_Reach_sn_r2 AS Reach_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Reach_sn_t2

DROP TABLE IF EXISTS synalog_home.Reach_sn_t3;
CREATE TABLE synalog_home.Reach_sn_t3 ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_t2.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_t2.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_t2.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_t2.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_t2 AS Reach_sn_t2, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_t2.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r3 AS (SELECT
  Reach_MultBodyAggAux_f5.node AS node,
  Reach_MultBodyAggAux_f5.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f5 AS Reach_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  Reach_sn_r3.node AS node,
  Reach_sn_r3.hops AS hops
FROM
  t_0_Reach_sn_r3 AS Reach_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Reach_sn_t3

DROP TABLE IF EXISTS synalog_home.Reach_sn_t4;
CREATE TABLE synalog_home.Reach_sn_t4 ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_t3.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_t3.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_t3.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_t3.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_t3 AS Reach_sn_t3, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_t3.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r4 AS (SELECT
  Reach_MultBodyAggAux_f6.node AS node,
  Reach_MultBodyAggAux_f6.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  Reach_sn_r4.node AS node,
  Reach_sn_r4.hops AS hops
FROM
  t_0_Reach_sn_r4 AS Reach_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Reach_sn_t4

DROP TABLE IF EXISTS synalog_home.Reach_sn_t5;
CREATE TABLE synalog_home.Reach_sn_t5 ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_t4.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_t4.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_t4.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_t4.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_t4 AS Reach_sn_t4, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_t4.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r5 AS (SELECT
  Reach_MultBodyAggAux_f7.node AS node,
  Reach_MultBodyAggAux_f7.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f7 AS Reach_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  Reach_sn_r5.node AS node,
  Reach_sn_r5.hops AS hops
FROM
  t_0_Reach_sn_r5 AS Reach_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Reach_sn_t5

DROP TABLE IF EXISTS synalog_home.Reach_sn_full;
CREATE TABLE synalog_home.Reach_sn_full ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      Reach_sn_delta.node AS node,
      Reach_sn_delta.hops AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta
   UNION ALL
  
    SELECT
      Reach_sn_t1.node AS node,
      Reach_sn_t1.hops AS hops
    FROM
      synalog_home.Reach_sn_t1 AS Reach_sn_t1
   UNION ALL
  
    SELECT
      Reach_sn_t2.node AS node,
      Reach_sn_t2.hops AS hops
    FROM
      synalog_home.Reach_sn_t2 AS Reach_sn_t2
   UNION ALL
  
    SELECT
      Reach_sn_t3.node AS node,
      Reach_sn_t3.hops AS hops
    FROM
      synalog_home.Reach_sn_t3 AS Reach_sn_t3
   UNION ALL
  
    SELECT
      Reach_sn_t4.node AS node,
      Reach_sn_t4.hops AS hops
    FROM
      synalog_home.Reach_sn_t4 AS Reach_sn_t4
   UNION ALL
  
    SELECT
      Reach_sn_t5.node AS node,
      Reach_sn_t5.hops AS hops
    FROM
      synalog_home.Reach_sn_t5 AS Reach_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.Reach_sn_full

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.Reach_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_delta.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_delta.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_delta.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_delta AS Reach_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_delta.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f8.node AS node,
  Reach_MultBodyAggAux_f8.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f8 AS Reach_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Reach_sn_step.node AS node,
  Reach_sn_step.hops AS hops
FROM
  t_0_Reach_sn_step AS Reach_sn_step
WHERE
  NOT ((if(toTypeName(Reach_sn_step.node) LIKE '%Float%' AND CAST(Reach_sn_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.node AS Nullable(String))), if(toTypeName(Reach_sn_step.hops) LIKE '%Float%' AND CAST(Reach_sn_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.Reach_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS node,
      0 AS hops
   UNION ALL
  
    SELECT
      Edge."to" AS node,
      ((((Reach_sn_new.hops) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Reach_sn_new.hops) + (1)) * toInt8(1)) - ((toFloat64(Reach_sn_new.hops)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS hops
    FROM
      synalog_home.Reach_sn_new AS Reach_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge."from" = Reach_sn_new.node) AND
      (Edge.ok = true)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.node AS node,
  Reach_MultBodyAggAux_f1.hops AS hops
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Reach_sn_back_step.node AS node,
  Reach_sn_back_step.hops AS hops
FROM
  t_0_Reach_sn_back_step AS Reach_sn_back_step
WHERE
  NOT ((if(toTypeName(Reach_sn_back_step.node) LIKE '%Float%' AND CAST(Reach_sn_back_step.node AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.node AS Nullable(String))), if(toTypeName(Reach_sn_back_step.hops) LIKE '%Float%' AND CAST(Reach_sn_back_step.hops AS Nullable(String)) = '-0', '0', CAST(Reach_sn_back_step.hops AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Reach_sn_full.node AS synalog_k0,
    Reach_sn_full.hops AS synalog_k1
  FROM
    synalog_home.Reach_sn_full AS Reach_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta;

SELECT
  Reach_sn_full.node AS node,
  Reach_sn_full.hops AS hops
FROM
  synalog_home.Reach_sn_full AS Reach_sn_full ORDER BY node;