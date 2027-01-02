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

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_0_C_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  C_MultBodyAggAux_f2.i AS i,
  C_MultBodyAggAux_f2.x AS x
FROM
  t_0_C_MultBodyAggAux_f2 AS C_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.C_sn_delta

DROP TABLE IF EXISTS synalog_home.C_sn_t0;
CREATE TABLE synalog_home.C_sn_t0 ENGINE = Memory AS SELECT
  C_sn_delta.i AS i,
  C_sn_delta.x AS x
FROM
  synalog_home.C_sn_delta AS C_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.C_sn_t0

DROP TABLE IF EXISTS synalog_home.C_sn_t1;
CREATE TABLE synalog_home.C_sn_t1 ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_t0.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_t0.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_t0.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_t0.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_t0.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_t0.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_t0.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_t0.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_t0.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_t0.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_t0 AS C_sn_t0
    WHERE
      (C_sn_t0.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r1 AS (SELECT
  C_MultBodyAggAux_f3.i AS i,
  C_MultBodyAggAux_f3.x AS x
FROM
  t_1_C_MultBodyAggAux_f3 AS C_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  C_sn_r1.i AS i,
  C_sn_r1.x AS x
FROM
  t_0_C_sn_r1 AS C_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.C_sn_t1

DROP TABLE IF EXISTS synalog_home.C_sn_t2;
CREATE TABLE synalog_home.C_sn_t2 ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_t1.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_t1.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_t1.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_t1.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_t1.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_t1.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_t1.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_t1.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_t1.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_t1.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_t1 AS C_sn_t1
    WHERE
      (C_sn_t1.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r2 AS (SELECT
  C_MultBodyAggAux_f4.i AS i,
  C_MultBodyAggAux_f4.x AS x
FROM
  t_1_C_MultBodyAggAux_f4 AS C_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  C_sn_r2.i AS i,
  C_sn_r2.x AS x
FROM
  t_0_C_sn_r2 AS C_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.C_sn_t2

DROP TABLE IF EXISTS synalog_home.C_sn_t3;
CREATE TABLE synalog_home.C_sn_t3 ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_t2.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_t2.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_t2.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_t2.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_t2.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_t2.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_t2.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_t2.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_t2.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_t2.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_t2 AS C_sn_t2
    WHERE
      (C_sn_t2.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r3 AS (SELECT
  C_MultBodyAggAux_f5.i AS i,
  C_MultBodyAggAux_f5.x AS x
FROM
  t_1_C_MultBodyAggAux_f5 AS C_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  C_sn_r3.i AS i,
  C_sn_r3.x AS x
FROM
  t_0_C_sn_r3 AS C_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.C_sn_t3

DROP TABLE IF EXISTS synalog_home.C_sn_t4;
CREATE TABLE synalog_home.C_sn_t4 ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_t3.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_t3.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_t3.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_t3.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_t3.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_t3.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_t3.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_t3.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_t3.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_t3.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_t3 AS C_sn_t3
    WHERE
      (C_sn_t3.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r4 AS (SELECT
  C_MultBodyAggAux_f6.i AS i,
  C_MultBodyAggAux_f6.x AS x
FROM
  t_1_C_MultBodyAggAux_f6 AS C_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  C_sn_r4.i AS i,
  C_sn_r4.x AS x
FROM
  t_0_C_sn_r4 AS C_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.C_sn_t4

DROP TABLE IF EXISTS synalog_home.C_sn_t5;
CREATE TABLE synalog_home.C_sn_t5 ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_t4.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_t4.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_t4.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_t4.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_t4.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_t4.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_t4.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_t4.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_t4.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_t4.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_t4 AS C_sn_t4
    WHERE
      (C_sn_t4.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r5 AS (SELECT
  C_MultBodyAggAux_f7.i AS i,
  C_MultBodyAggAux_f7.x AS x
FROM
  t_1_C_MultBodyAggAux_f7 AS C_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  C_sn_r5.i AS i,
  C_sn_r5.x AS x
FROM
  t_0_C_sn_r5 AS C_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.C_sn_t5

DROP TABLE IF EXISTS synalog_home.C_sn_full;
CREATE TABLE synalog_home.C_sn_full ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      C_sn_delta.i AS i,
      C_sn_delta.x AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
   UNION ALL
  
    SELECT
      C_sn_t1.i AS i,
      C_sn_t1.x AS x
    FROM
      synalog_home.C_sn_t1 AS C_sn_t1
   UNION ALL
  
    SELECT
      C_sn_t2.i AS i,
      C_sn_t2.x AS x
    FROM
      synalog_home.C_sn_t2 AS C_sn_t2
   UNION ALL
  
    SELECT
      C_sn_t3.i AS i,
      C_sn_t3.x AS x
    FROM
      synalog_home.C_sn_t3 AS C_sn_t3
   UNION ALL
  
    SELECT
      C_sn_t4.i AS i,
      C_sn_t4.x AS x
    FROM
      synalog_home.C_sn_t4 AS C_sn_t4
   UNION ALL
  
    SELECT
      C_sn_t5.i AS i,
      C_sn_t5.x AS x
    FROM
      synalog_home.C_sn_t5 AS C_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.C_sn_full

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.C_sn_new;
CREATE TABLE synalog_home.C_sn_new ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_delta.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_delta.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_delta.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_delta.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_delta.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_delta.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_delta.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  NOT ((if(toTypeName(C_sn_step.i) LIKE '%Float%' AND CAST(C_sn_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_step.i AS Nullable(String))), if(toTypeName(C_sn_step.x) LIKE '%Float%' AND CAST(C_sn_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.C_sn_delta;
CREATE TABLE synalog_home.C_sn_delta ENGINE = Memory AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((((C_sn_new.i) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C_sn_new.i) + (1)) * toInt8(1)) - ((toFloat64(C_sn_new.i)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS i,
      CASE WHEN (((C_sn_new.x) % NULLIF(2, 0)) = 0) THEN if(2 = 0, NULL, toInt64(intDiv(C_sn_new.x, if(2 = 0, 1, 2)))) ELSE (((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((3) * (C_sn_new.x)) + (1)) * toInt8(1)) - (((toFloat64(3)) * (toFloat64(C_sn_new.x))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS x
    FROM
      synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  NOT ((if(toTypeName(C_sn_back_step.i) LIKE '%Float%' AND CAST(C_sn_back_step.i AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.i AS Nullable(String))), if(toTypeName(C_sn_back_step.x) LIKE '%Float%' AND CAST(C_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(C_sn_back_step.x AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    C_sn_full.i AS synalog_k0,
    C_sn_full.x AS synalog_k1
  FROM
    synalog_home.C_sn_full AS C_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.C_sn_full SELECT * FROM synalog_home.C_sn_delta;

SELECT
  MAX(C_sn_full.i) AS n
FROM
  synalog_home.C_sn_full AS C_sn_full;