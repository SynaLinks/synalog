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

DROP TABLE IF EXISTS synalog_home.F_sn_delta;
CREATE TABLE synalog_home.F_sn_delta ENGINE = Memory AS WITH t_0_F_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  F_MultBodyAggAux_f2.a AS a,
  F_MultBodyAggAux_f2.b AS b
FROM
  t_0_F_MultBodyAggAux_f2 AS F_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.F_sn_delta

DROP TABLE IF EXISTS synalog_home.F_sn_t0;
CREATE TABLE synalog_home.F_sn_t0 ENGINE = Memory AS SELECT
  F_sn_delta.a AS a,
  F_sn_delta.b AS b
FROM
  synalog_home.F_sn_delta AS F_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.F_sn_t0

DROP TABLE IF EXISTS synalog_home.F_sn_t1;
CREATE TABLE synalog_home.F_sn_t1 ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_t0.b AS a,
      ((((F_sn_t0.a) + (F_sn_t0.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_t0.a) + (F_sn_t0.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_t0.a) + (F_sn_t0.b)) * toInt8(1)) - ((toFloat64(F_sn_t0.a)) + (toFloat64(F_sn_t0.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_t0 AS F_sn_t0
    WHERE
      (F_sn_t0.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_r1 AS (SELECT
  F_MultBodyAggAux_f3.a AS a,
  F_MultBodyAggAux_f3.b AS b
FROM
  t_1_F_MultBodyAggAux_f3 AS F_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  F_sn_r1.a AS a,
  F_sn_r1.b AS b
FROM
  t_0_F_sn_r1 AS F_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.F_sn_t1

DROP TABLE IF EXISTS synalog_home.F_sn_t2;
CREATE TABLE synalog_home.F_sn_t2 ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_t1.b AS a,
      ((((F_sn_t1.a) + (F_sn_t1.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_t1.a) + (F_sn_t1.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_t1.a) + (F_sn_t1.b)) * toInt8(1)) - ((toFloat64(F_sn_t1.a)) + (toFloat64(F_sn_t1.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_t1 AS F_sn_t1
    WHERE
      (F_sn_t1.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_r2 AS (SELECT
  F_MultBodyAggAux_f4.a AS a,
  F_MultBodyAggAux_f4.b AS b
FROM
  t_1_F_MultBodyAggAux_f4 AS F_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  F_sn_r2.a AS a,
  F_sn_r2.b AS b
FROM
  t_0_F_sn_r2 AS F_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.F_sn_t2

DROP TABLE IF EXISTS synalog_home.F_sn_t3;
CREATE TABLE synalog_home.F_sn_t3 ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_t2.b AS a,
      ((((F_sn_t2.a) + (F_sn_t2.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_t2.a) + (F_sn_t2.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_t2.a) + (F_sn_t2.b)) * toInt8(1)) - ((toFloat64(F_sn_t2.a)) + (toFloat64(F_sn_t2.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_t2 AS F_sn_t2
    WHERE
      (F_sn_t2.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_r3 AS (SELECT
  F_MultBodyAggAux_f5.a AS a,
  F_MultBodyAggAux_f5.b AS b
FROM
  t_1_F_MultBodyAggAux_f5 AS F_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  F_sn_r3.a AS a,
  F_sn_r3.b AS b
FROM
  t_0_F_sn_r3 AS F_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.F_sn_t3

DROP TABLE IF EXISTS synalog_home.F_sn_t4;
CREATE TABLE synalog_home.F_sn_t4 ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_t3.b AS a,
      ((((F_sn_t3.a) + (F_sn_t3.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_t3.a) + (F_sn_t3.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_t3.a) + (F_sn_t3.b)) * toInt8(1)) - ((toFloat64(F_sn_t3.a)) + (toFloat64(F_sn_t3.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_t3 AS F_sn_t3
    WHERE
      (F_sn_t3.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_r4 AS (SELECT
  F_MultBodyAggAux_f6.a AS a,
  F_MultBodyAggAux_f6.b AS b
FROM
  t_1_F_MultBodyAggAux_f6 AS F_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  F_sn_r4.a AS a,
  F_sn_r4.b AS b
FROM
  t_0_F_sn_r4 AS F_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.F_sn_t4

DROP TABLE IF EXISTS synalog_home.F_sn_t5;
CREATE TABLE synalog_home.F_sn_t5 ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_t4.b AS a,
      ((((F_sn_t4.a) + (F_sn_t4.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_t4.a) + (F_sn_t4.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_t4.a) + (F_sn_t4.b)) * toInt8(1)) - ((toFloat64(F_sn_t4.a)) + (toFloat64(F_sn_t4.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_t4 AS F_sn_t4
    WHERE
      (F_sn_t4.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_r5 AS (SELECT
  F_MultBodyAggAux_f7.a AS a,
  F_MultBodyAggAux_f7.b AS b
FROM
  t_1_F_MultBodyAggAux_f7 AS F_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  F_sn_r5.a AS a,
  F_sn_r5.b AS b
FROM
  t_0_F_sn_r5 AS F_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.F_sn_t5

DROP TABLE IF EXISTS synalog_home.F_sn_full;
CREATE TABLE synalog_home.F_sn_full ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      F_sn_delta.a AS a,
      F_sn_delta.b AS b
    FROM
      synalog_home.F_sn_delta AS F_sn_delta
   UNION ALL
  
    SELECT
      F_sn_t1.a AS a,
      F_sn_t1.b AS b
    FROM
      synalog_home.F_sn_t1 AS F_sn_t1
   UNION ALL
  
    SELECT
      F_sn_t2.a AS a,
      F_sn_t2.b AS b
    FROM
      synalog_home.F_sn_t2 AS F_sn_t2
   UNION ALL
  
    SELECT
      F_sn_t3.a AS a,
      F_sn_t3.b AS b
    FROM
      synalog_home.F_sn_t3 AS F_sn_t3
   UNION ALL
  
    SELECT
      F_sn_t4.a AS a,
      F_sn_t4.b AS b
    FROM
      synalog_home.F_sn_t4 AS F_sn_t4
   UNION ALL
  
    SELECT
      F_sn_t5.a AS a,
      F_sn_t5.b AS b
    FROM
      synalog_home.F_sn_t5 AS F_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.F_sn_full

DROP TABLE IF EXISTS synalog_home.F_sn_new;
CREATE TABLE synalog_home.F_sn_new ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_delta.b AS a,
      ((((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1)) - ((toFloat64(F_sn_delta.a)) + (toFloat64(F_sn_delta.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_delta AS F_sn_delta
    WHERE
      (F_sn_delta.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_step AS (SELECT
  F_MultBodyAggAux_f8.a AS a,
  F_MultBodyAggAux_f8.b AS b
FROM
  t_1_F_MultBodyAggAux_f8 AS F_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  F_sn_step.a AS a,
  F_sn_step.b AS b
FROM
  t_0_F_sn_step AS F_sn_step
WHERE
  NOT ((if(toTypeName(F_sn_step.a) LIKE '%Float%' AND CAST(F_sn_step.a AS Nullable(String)) = '-0', '0', CAST(F_sn_step.a AS Nullable(String))), if(toTypeName(F_sn_step.b) LIKE '%Float%' AND CAST(F_sn_step.b AS Nullable(String)) = '-0', '0', CAST(F_sn_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    F_sn_full.a AS synalog_k0,
    F_sn_full.b AS synalog_k1
  FROM
    synalog_home.F_sn_full AS F_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.F_sn_full SELECT * FROM synalog_home.F_sn_new;

DROP TABLE IF EXISTS synalog_home.F_sn_delta;
CREATE TABLE synalog_home.F_sn_delta ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_new.b AS a,
      ((((F_sn_new.a) + (F_sn_new.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_new.a) + (F_sn_new.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_new.a) + (F_sn_new.b)) * toInt8(1)) - ((toFloat64(F_sn_new.a)) + (toFloat64(F_sn_new.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_new AS F_sn_new
    WHERE
      (F_sn_new.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_back_step AS (SELECT
  F_MultBodyAggAux_f1.a AS a,
  F_MultBodyAggAux_f1.b AS b
FROM
  t_1_F_MultBodyAggAux_f1 AS F_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  F_sn_back_step.a AS a,
  F_sn_back_step.b AS b
FROM
  t_0_F_sn_back_step AS F_sn_back_step
WHERE
  NOT ((if(toTypeName(F_sn_back_step.a) LIKE '%Float%' AND CAST(F_sn_back_step.a AS Nullable(String)) = '-0', '0', CAST(F_sn_back_step.a AS Nullable(String))), if(toTypeName(F_sn_back_step.b) LIKE '%Float%' AND CAST(F_sn_back_step.b AS Nullable(String)) = '-0', '0', CAST(F_sn_back_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    F_sn_full.a AS synalog_k0,
    F_sn_full.b AS synalog_k1
  FROM
    synalog_home.F_sn_full AS F_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.F_sn_full SELECT * FROM synalog_home.F_sn_delta;

DROP TABLE IF EXISTS synalog_home.F_sn_new;
CREATE TABLE synalog_home.F_sn_new ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_delta.b AS a,
      ((((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1)) - ((toFloat64(F_sn_delta.a)) + (toFloat64(F_sn_delta.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_delta AS F_sn_delta
    WHERE
      (F_sn_delta.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_step AS (SELECT
  F_MultBodyAggAux_f8.a AS a,
  F_MultBodyAggAux_f8.b AS b
FROM
  t_1_F_MultBodyAggAux_f8 AS F_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  F_sn_step.a AS a,
  F_sn_step.b AS b
FROM
  t_0_F_sn_step AS F_sn_step
WHERE
  NOT ((if(toTypeName(F_sn_step.a) LIKE '%Float%' AND CAST(F_sn_step.a AS Nullable(String)) = '-0', '0', CAST(F_sn_step.a AS Nullable(String))), if(toTypeName(F_sn_step.b) LIKE '%Float%' AND CAST(F_sn_step.b AS Nullable(String)) = '-0', '0', CAST(F_sn_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    F_sn_full.a AS synalog_k0,
    F_sn_full.b AS synalog_k1
  FROM
    synalog_home.F_sn_full AS F_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.F_sn_full SELECT * FROM synalog_home.F_sn_new;

DROP TABLE IF EXISTS synalog_home.F_sn_delta;
CREATE TABLE synalog_home.F_sn_delta ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_new.b AS a,
      ((((F_sn_new.a) + (F_sn_new.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_new.a) + (F_sn_new.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_new.a) + (F_sn_new.b)) * toInt8(1)) - ((toFloat64(F_sn_new.a)) + (toFloat64(F_sn_new.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_new AS F_sn_new
    WHERE
      (F_sn_new.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_back_step AS (SELECT
  F_MultBodyAggAux_f1.a AS a,
  F_MultBodyAggAux_f1.b AS b
FROM
  t_1_F_MultBodyAggAux_f1 AS F_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  F_sn_back_step.a AS a,
  F_sn_back_step.b AS b
FROM
  t_0_F_sn_back_step AS F_sn_back_step
WHERE
  NOT ((if(toTypeName(F_sn_back_step.a) LIKE '%Float%' AND CAST(F_sn_back_step.a AS Nullable(String)) = '-0', '0', CAST(F_sn_back_step.a AS Nullable(String))), if(toTypeName(F_sn_back_step.b) LIKE '%Float%' AND CAST(F_sn_back_step.b AS Nullable(String)) = '-0', '0', CAST(F_sn_back_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    F_sn_full.a AS synalog_k0,
    F_sn_full.b AS synalog_k1
  FROM
    synalog_home.F_sn_full AS F_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.F_sn_full SELECT * FROM synalog_home.F_sn_delta;

DROP TABLE IF EXISTS synalog_home.F_sn_new;
CREATE TABLE synalog_home.F_sn_new ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_delta.b AS a,
      ((((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1)) - ((toFloat64(F_sn_delta.a)) + (toFloat64(F_sn_delta.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_delta AS F_sn_delta
    WHERE
      (F_sn_delta.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_step AS (SELECT
  F_MultBodyAggAux_f8.a AS a,
  F_MultBodyAggAux_f8.b AS b
FROM
  t_1_F_MultBodyAggAux_f8 AS F_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  F_sn_step.a AS a,
  F_sn_step.b AS b
FROM
  t_0_F_sn_step AS F_sn_step
WHERE
  NOT ((if(toTypeName(F_sn_step.a) LIKE '%Float%' AND CAST(F_sn_step.a AS Nullable(String)) = '-0', '0', CAST(F_sn_step.a AS Nullable(String))), if(toTypeName(F_sn_step.b) LIKE '%Float%' AND CAST(F_sn_step.b AS Nullable(String)) = '-0', '0', CAST(F_sn_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    F_sn_full.a AS synalog_k0,
    F_sn_full.b AS synalog_k1
  FROM
    synalog_home.F_sn_full AS F_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.F_sn_full SELECT * FROM synalog_home.F_sn_new;

DROP TABLE IF EXISTS synalog_home.F_sn_delta;
CREATE TABLE synalog_home.F_sn_delta ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_new.b AS a,
      ((((F_sn_new.a) + (F_sn_new.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_new.a) + (F_sn_new.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_new.a) + (F_sn_new.b)) * toInt8(1)) - ((toFloat64(F_sn_new.a)) + (toFloat64(F_sn_new.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_new AS F_sn_new
    WHERE
      (F_sn_new.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_back_step AS (SELECT
  F_MultBodyAggAux_f1.a AS a,
  F_MultBodyAggAux_f1.b AS b
FROM
  t_1_F_MultBodyAggAux_f1 AS F_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  F_sn_back_step.a AS a,
  F_sn_back_step.b AS b
FROM
  t_0_F_sn_back_step AS F_sn_back_step
WHERE
  NOT ((if(toTypeName(F_sn_back_step.a) LIKE '%Float%' AND CAST(F_sn_back_step.a AS Nullable(String)) = '-0', '0', CAST(F_sn_back_step.a AS Nullable(String))), if(toTypeName(F_sn_back_step.b) LIKE '%Float%' AND CAST(F_sn_back_step.b AS Nullable(String)) = '-0', '0', CAST(F_sn_back_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    F_sn_full.a AS synalog_k0,
    F_sn_full.b AS synalog_k1
  FROM
    synalog_home.F_sn_full AS F_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.F_sn_full SELECT * FROM synalog_home.F_sn_delta;

DROP TABLE IF EXISTS synalog_home.F_sn_new;
CREATE TABLE synalog_home.F_sn_new ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_delta.b AS a,
      ((((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1)) - ((toFloat64(F_sn_delta.a)) + (toFloat64(F_sn_delta.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_delta AS F_sn_delta
    WHERE
      (F_sn_delta.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_step AS (SELECT
  F_MultBodyAggAux_f8.a AS a,
  F_MultBodyAggAux_f8.b AS b
FROM
  t_1_F_MultBodyAggAux_f8 AS F_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  F_sn_step.a AS a,
  F_sn_step.b AS b
FROM
  t_0_F_sn_step AS F_sn_step
WHERE
  NOT ((if(toTypeName(F_sn_step.a) LIKE '%Float%' AND CAST(F_sn_step.a AS Nullable(String)) = '-0', '0', CAST(F_sn_step.a AS Nullable(String))), if(toTypeName(F_sn_step.b) LIKE '%Float%' AND CAST(F_sn_step.b AS Nullable(String)) = '-0', '0', CAST(F_sn_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    F_sn_full.a AS synalog_k0,
    F_sn_full.b AS synalog_k1
  FROM
    synalog_home.F_sn_full AS F_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.F_sn_full SELECT * FROM synalog_home.F_sn_new;

DROP TABLE IF EXISTS synalog_home.F_sn_delta;
CREATE TABLE synalog_home.F_sn_delta ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_new.b AS a,
      ((((F_sn_new.a) + (F_sn_new.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_new.a) + (F_sn_new.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_new.a) + (F_sn_new.b)) * toInt8(1)) - ((toFloat64(F_sn_new.a)) + (toFloat64(F_sn_new.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_new AS F_sn_new
    WHERE
      (F_sn_new.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_back_step AS (SELECT
  F_MultBodyAggAux_f1.a AS a,
  F_MultBodyAggAux_f1.b AS b
FROM
  t_1_F_MultBodyAggAux_f1 AS F_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  F_sn_back_step.a AS a,
  F_sn_back_step.b AS b
FROM
  t_0_F_sn_back_step AS F_sn_back_step
WHERE
  NOT ((if(toTypeName(F_sn_back_step.a) LIKE '%Float%' AND CAST(F_sn_back_step.a AS Nullable(String)) = '-0', '0', CAST(F_sn_back_step.a AS Nullable(String))), if(toTypeName(F_sn_back_step.b) LIKE '%Float%' AND CAST(F_sn_back_step.b AS Nullable(String)) = '-0', '0', CAST(F_sn_back_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    F_sn_full.a AS synalog_k0,
    F_sn_full.b AS synalog_k1
  FROM
    synalog_home.F_sn_full AS F_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.F_sn_full SELECT * FROM synalog_home.F_sn_delta;

DROP TABLE IF EXISTS synalog_home.F_sn_new;
CREATE TABLE synalog_home.F_sn_new ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_delta.b AS a,
      ((((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_delta.a) + (F_sn_delta.b)) * toInt8(1)) - ((toFloat64(F_sn_delta.a)) + (toFloat64(F_sn_delta.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_delta AS F_sn_delta
    WHERE
      (F_sn_delta.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_step AS (SELECT
  F_MultBodyAggAux_f8.a AS a,
  F_MultBodyAggAux_f8.b AS b
FROM
  t_1_F_MultBodyAggAux_f8 AS F_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  F_sn_step.a AS a,
  F_sn_step.b AS b
FROM
  t_0_F_sn_step AS F_sn_step
WHERE
  NOT ((if(toTypeName(F_sn_step.a) LIKE '%Float%' AND CAST(F_sn_step.a AS Nullable(String)) = '-0', '0', CAST(F_sn_step.a AS Nullable(String))), if(toTypeName(F_sn_step.b) LIKE '%Float%' AND CAST(F_sn_step.b AS Nullable(String)) = '-0', '0', CAST(F_sn_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    F_sn_full.a AS synalog_k0,
    F_sn_full.b AS synalog_k1
  FROM
    synalog_home.F_sn_full AS F_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.F_sn_full SELECT * FROM synalog_home.F_sn_new;

DROP TABLE IF EXISTS synalog_home.F_sn_delta;
CREATE TABLE synalog_home.F_sn_delta ENGINE = Memory AS WITH t_1_F_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_sn_new.b AS a,
      ((((F_sn_new.a) + (F_sn_new.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((F_sn_new.a) + (F_sn_new.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((F_sn_new.a) + (F_sn_new.b)) * toInt8(1)) - ((toFloat64(F_sn_new.a)) + (toFloat64(F_sn_new.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b
    FROM
      synalog_home.F_sn_new AS F_sn_new
    WHERE
      (F_sn_new.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_0_F_sn_back_step AS (SELECT
  F_MultBodyAggAux_f1.a AS a,
  F_MultBodyAggAux_f1.b AS b
FROM
  t_1_F_MultBodyAggAux_f1 AS F_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  F_sn_back_step.a AS a,
  F_sn_back_step.b AS b
FROM
  t_0_F_sn_back_step AS F_sn_back_step
WHERE
  NOT ((if(toTypeName(F_sn_back_step.a) LIKE '%Float%' AND CAST(F_sn_back_step.a AS Nullable(String)) = '-0', '0', CAST(F_sn_back_step.a AS Nullable(String))), if(toTypeName(F_sn_back_step.b) LIKE '%Float%' AND CAST(F_sn_back_step.b AS Nullable(String)) = '-0', '0', CAST(F_sn_back_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    F_sn_full.a AS synalog_k0,
    F_sn_full.b AS synalog_k1
  FROM
    synalog_home.F_sn_full AS F_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.F_sn_full SELECT * FROM synalog_home.F_sn_delta;

SELECT
  F_sn_full.a AS a,
  F_sn_full.b AS b
FROM
  synalog_home.F_sn_full AS F_sn_full ORDER BY a, b;