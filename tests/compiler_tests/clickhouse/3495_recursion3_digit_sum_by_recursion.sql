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

DROP TABLE IF EXISTS synalog_home.S_sn_delta;
CREATE TABLE synalog_home.S_sn_delta ENGINE = Memory AS WITH t_0_S_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  )
SELECT
  S_MultBodyAggAux_f2.rest AS rest,
  S_MultBodyAggAux_f2.sum AS sum
FROM
  t_0_S_MultBodyAggAux_f2 AS S_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.S_sn_delta

DROP TABLE IF EXISTS synalog_home.S_sn_t0;
CREATE TABLE synalog_home.S_sn_t0 ENGINE = Memory AS SELECT
  S_sn_delta.rest AS rest,
  S_sn_delta.sum AS sum
FROM
  synalog_home.S_sn_delta AS S_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.S_sn_t0

DROP TABLE IF EXISTS synalog_home.S_sn_t1;
CREATE TABLE synalog_home.S_sn_t1 ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_t0.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_t0.sum) + (((S_sn_t0.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_t0.sum) + (((S_sn_t0.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_t0.sum) + (((S_sn_t0.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_t0.sum)) + (toFloat64(((S_sn_t0.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_t0 AS S_sn_t0
    WHERE
      (S_sn_t0.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r1 AS (SELECT
  S_MultBodyAggAux_f3.rest AS rest,
  S_MultBodyAggAux_f3.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f3 AS S_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  S_sn_r1.rest AS rest,
  S_sn_r1.sum AS sum
FROM
  t_0_S_sn_r1 AS S_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.S_sn_t1

DROP TABLE IF EXISTS synalog_home.S_sn_t2;
CREATE TABLE synalog_home.S_sn_t2 ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_t1.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_t1.sum) + (((S_sn_t1.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_t1.sum) + (((S_sn_t1.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_t1.sum) + (((S_sn_t1.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_t1.sum)) + (toFloat64(((S_sn_t1.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_t1 AS S_sn_t1
    WHERE
      (S_sn_t1.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r2 AS (SELECT
  S_MultBodyAggAux_f4.rest AS rest,
  S_MultBodyAggAux_f4.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f4 AS S_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  S_sn_r2.rest AS rest,
  S_sn_r2.sum AS sum
FROM
  t_0_S_sn_r2 AS S_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.S_sn_t2

DROP TABLE IF EXISTS synalog_home.S_sn_t3;
CREATE TABLE synalog_home.S_sn_t3 ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_t2.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_t2.sum) + (((S_sn_t2.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_t2.sum) + (((S_sn_t2.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_t2.sum) + (((S_sn_t2.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_t2.sum)) + (toFloat64(((S_sn_t2.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_t2 AS S_sn_t2
    WHERE
      (S_sn_t2.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r3 AS (SELECT
  S_MultBodyAggAux_f5.rest AS rest,
  S_MultBodyAggAux_f5.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f5 AS S_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  S_sn_r3.rest AS rest,
  S_sn_r3.sum AS sum
FROM
  t_0_S_sn_r3 AS S_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.S_sn_t3

DROP TABLE IF EXISTS synalog_home.S_sn_t4;
CREATE TABLE synalog_home.S_sn_t4 ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_t3.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_t3.sum) + (((S_sn_t3.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_t3.sum) + (((S_sn_t3.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_t3.sum) + (((S_sn_t3.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_t3.sum)) + (toFloat64(((S_sn_t3.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_t3 AS S_sn_t3
    WHERE
      (S_sn_t3.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r4 AS (SELECT
  S_MultBodyAggAux_f6.rest AS rest,
  S_MultBodyAggAux_f6.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f6 AS S_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  S_sn_r4.rest AS rest,
  S_sn_r4.sum AS sum
FROM
  t_0_S_sn_r4 AS S_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.S_sn_t4

DROP TABLE IF EXISTS synalog_home.S_sn_t5;
CREATE TABLE synalog_home.S_sn_t5 ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_t4.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_t4.sum) + (((S_sn_t4.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_t4.sum) + (((S_sn_t4.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_t4.sum) + (((S_sn_t4.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_t4.sum)) + (toFloat64(((S_sn_t4.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_t4 AS S_sn_t4
    WHERE
      (S_sn_t4.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r5 AS (SELECT
  S_MultBodyAggAux_f7.rest AS rest,
  S_MultBodyAggAux_f7.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f7 AS S_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  S_sn_r5.rest AS rest,
  S_sn_r5.sum AS sum
FROM
  t_0_S_sn_r5 AS S_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.S_sn_t5

DROP TABLE IF EXISTS synalog_home.S_sn_full;
CREATE TABLE synalog_home.S_sn_full ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      S_sn_delta.rest AS rest,
      S_sn_delta.sum AS sum
    FROM
      synalog_home.S_sn_delta AS S_sn_delta
   UNION ALL
  
    SELECT
      S_sn_t1.rest AS rest,
      S_sn_t1.sum AS sum
    FROM
      synalog_home.S_sn_t1 AS S_sn_t1
   UNION ALL
  
    SELECT
      S_sn_t2.rest AS rest,
      S_sn_t2.sum AS sum
    FROM
      synalog_home.S_sn_t2 AS S_sn_t2
   UNION ALL
  
    SELECT
      S_sn_t3.rest AS rest,
      S_sn_t3.sum AS sum
    FROM
      synalog_home.S_sn_t3 AS S_sn_t3
   UNION ALL
  
    SELECT
      S_sn_t4.rest AS rest,
      S_sn_t4.sum AS sum
    FROM
      synalog_home.S_sn_t4 AS S_sn_t4
   UNION ALL
  
    SELECT
      S_sn_t5.rest AS rest,
      S_sn_t5.sum AS sum
    FROM
      synalog_home.S_sn_t5 AS S_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.S_sn_full

DROP TABLE IF EXISTS synalog_home.S_sn_new;
CREATE TABLE synalog_home.S_sn_new ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_delta.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_delta.sum)) + (toFloat64(((S_sn_delta.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_delta AS S_sn_delta
    WHERE
      (S_sn_delta.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f8.rest AS rest,
  S_MultBodyAggAux_f8.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f8 AS S_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  S_sn_step.rest AS rest,
  S_sn_step.sum AS sum
FROM
  t_0_S_sn_step AS S_sn_step
WHERE
  NOT ((if(toTypeName(S_sn_step.rest) LIKE '%Float%' AND CAST(S_sn_step.rest AS Nullable(String)) = '-0', '0', CAST(S_sn_step.rest AS Nullable(String))), if(toTypeName(S_sn_step.sum) LIKE '%Float%' AND CAST(S_sn_step.sum AS Nullable(String)) = '-0', '0', CAST(S_sn_step.sum AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    S_sn_full.rest AS synalog_k0,
    S_sn_full.sum AS synalog_k1
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.S_sn_delta;
CREATE TABLE synalog_home.S_sn_delta ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_new.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_new.sum)) + (toFloat64(((S_sn_new.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_new AS S_sn_new
    WHERE
      (S_sn_new.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f1.rest AS rest,
  S_MultBodyAggAux_f1.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f1 AS S_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  S_sn_back_step.rest AS rest,
  S_sn_back_step.sum AS sum
FROM
  t_0_S_sn_back_step AS S_sn_back_step
WHERE
  NOT ((if(toTypeName(S_sn_back_step.rest) LIKE '%Float%' AND CAST(S_sn_back_step.rest AS Nullable(String)) = '-0', '0', CAST(S_sn_back_step.rest AS Nullable(String))), if(toTypeName(S_sn_back_step.sum) LIKE '%Float%' AND CAST(S_sn_back_step.sum AS Nullable(String)) = '-0', '0', CAST(S_sn_back_step.sum AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    S_sn_full.rest AS synalog_k0,
    S_sn_full.sum AS synalog_k1
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_delta;

DROP TABLE IF EXISTS synalog_home.S_sn_new;
CREATE TABLE synalog_home.S_sn_new ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_delta.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_delta.sum)) + (toFloat64(((S_sn_delta.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_delta AS S_sn_delta
    WHERE
      (S_sn_delta.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f8.rest AS rest,
  S_MultBodyAggAux_f8.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f8 AS S_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  S_sn_step.rest AS rest,
  S_sn_step.sum AS sum
FROM
  t_0_S_sn_step AS S_sn_step
WHERE
  NOT ((if(toTypeName(S_sn_step.rest) LIKE '%Float%' AND CAST(S_sn_step.rest AS Nullable(String)) = '-0', '0', CAST(S_sn_step.rest AS Nullable(String))), if(toTypeName(S_sn_step.sum) LIKE '%Float%' AND CAST(S_sn_step.sum AS Nullable(String)) = '-0', '0', CAST(S_sn_step.sum AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    S_sn_full.rest AS synalog_k0,
    S_sn_full.sum AS synalog_k1
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.S_sn_delta;
CREATE TABLE synalog_home.S_sn_delta ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_new.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_new.sum)) + (toFloat64(((S_sn_new.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_new AS S_sn_new
    WHERE
      (S_sn_new.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f1.rest AS rest,
  S_MultBodyAggAux_f1.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f1 AS S_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  S_sn_back_step.rest AS rest,
  S_sn_back_step.sum AS sum
FROM
  t_0_S_sn_back_step AS S_sn_back_step
WHERE
  NOT ((if(toTypeName(S_sn_back_step.rest) LIKE '%Float%' AND CAST(S_sn_back_step.rest AS Nullable(String)) = '-0', '0', CAST(S_sn_back_step.rest AS Nullable(String))), if(toTypeName(S_sn_back_step.sum) LIKE '%Float%' AND CAST(S_sn_back_step.sum AS Nullable(String)) = '-0', '0', CAST(S_sn_back_step.sum AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    S_sn_full.rest AS synalog_k0,
    S_sn_full.sum AS synalog_k1
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_delta;

DROP TABLE IF EXISTS synalog_home.S_sn_new;
CREATE TABLE synalog_home.S_sn_new ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_delta.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_delta.sum)) + (toFloat64(((S_sn_delta.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_delta AS S_sn_delta
    WHERE
      (S_sn_delta.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f8.rest AS rest,
  S_MultBodyAggAux_f8.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f8 AS S_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  S_sn_step.rest AS rest,
  S_sn_step.sum AS sum
FROM
  t_0_S_sn_step AS S_sn_step
WHERE
  NOT ((if(toTypeName(S_sn_step.rest) LIKE '%Float%' AND CAST(S_sn_step.rest AS Nullable(String)) = '-0', '0', CAST(S_sn_step.rest AS Nullable(String))), if(toTypeName(S_sn_step.sum) LIKE '%Float%' AND CAST(S_sn_step.sum AS Nullable(String)) = '-0', '0', CAST(S_sn_step.sum AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    S_sn_full.rest AS synalog_k0,
    S_sn_full.sum AS synalog_k1
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.S_sn_delta;
CREATE TABLE synalog_home.S_sn_delta ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_new.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_new.sum)) + (toFloat64(((S_sn_new.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_new AS S_sn_new
    WHERE
      (S_sn_new.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f1.rest AS rest,
  S_MultBodyAggAux_f1.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f1 AS S_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  S_sn_back_step.rest AS rest,
  S_sn_back_step.sum AS sum
FROM
  t_0_S_sn_back_step AS S_sn_back_step
WHERE
  NOT ((if(toTypeName(S_sn_back_step.rest) LIKE '%Float%' AND CAST(S_sn_back_step.rest AS Nullable(String)) = '-0', '0', CAST(S_sn_back_step.rest AS Nullable(String))), if(toTypeName(S_sn_back_step.sum) LIKE '%Float%' AND CAST(S_sn_back_step.sum AS Nullable(String)) = '-0', '0', CAST(S_sn_back_step.sum AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    S_sn_full.rest AS synalog_k0,
    S_sn_full.sum AS synalog_k1
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_delta;

DROP TABLE IF EXISTS synalog_home.S_sn_new;
CREATE TABLE synalog_home.S_sn_new ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_delta.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_delta.sum)) + (toFloat64(((S_sn_delta.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_delta AS S_sn_delta
    WHERE
      (S_sn_delta.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f8.rest AS rest,
  S_MultBodyAggAux_f8.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f8 AS S_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  S_sn_step.rest AS rest,
  S_sn_step.sum AS sum
FROM
  t_0_S_sn_step AS S_sn_step
WHERE
  NOT ((if(toTypeName(S_sn_step.rest) LIKE '%Float%' AND CAST(S_sn_step.rest AS Nullable(String)) = '-0', '0', CAST(S_sn_step.rest AS Nullable(String))), if(toTypeName(S_sn_step.sum) LIKE '%Float%' AND CAST(S_sn_step.sum AS Nullable(String)) = '-0', '0', CAST(S_sn_step.sum AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    S_sn_full.rest AS synalog_k0,
    S_sn_full.sum AS synalog_k1
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.S_sn_delta;
CREATE TABLE synalog_home.S_sn_delta ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_new.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_new.sum)) + (toFloat64(((S_sn_new.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_new AS S_sn_new
    WHERE
      (S_sn_new.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f1.rest AS rest,
  S_MultBodyAggAux_f1.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f1 AS S_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  S_sn_back_step.rest AS rest,
  S_sn_back_step.sum AS sum
FROM
  t_0_S_sn_back_step AS S_sn_back_step
WHERE
  NOT ((if(toTypeName(S_sn_back_step.rest) LIKE '%Float%' AND CAST(S_sn_back_step.rest AS Nullable(String)) = '-0', '0', CAST(S_sn_back_step.rest AS Nullable(String))), if(toTypeName(S_sn_back_step.sum) LIKE '%Float%' AND CAST(S_sn_back_step.sum AS Nullable(String)) = '-0', '0', CAST(S_sn_back_step.sum AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    S_sn_full.rest AS synalog_k0,
    S_sn_full.sum AS synalog_k1
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_delta;

DROP TABLE IF EXISTS synalog_home.S_sn_new;
CREATE TABLE synalog_home.S_sn_new ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_delta.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_delta.sum) + (((S_sn_delta.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_delta.sum)) + (toFloat64(((S_sn_delta.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_delta AS S_sn_delta
    WHERE
      (S_sn_delta.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f8.rest AS rest,
  S_MultBodyAggAux_f8.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f8 AS S_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  S_sn_step.rest AS rest,
  S_sn_step.sum AS sum
FROM
  t_0_S_sn_step AS S_sn_step
WHERE
  NOT ((if(toTypeName(S_sn_step.rest) LIKE '%Float%' AND CAST(S_sn_step.rest AS Nullable(String)) = '-0', '0', CAST(S_sn_step.rest AS Nullable(String))), if(toTypeName(S_sn_step.sum) LIKE '%Float%' AND CAST(S_sn_step.sum AS Nullable(String)) = '-0', '0', CAST(S_sn_step.sum AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    S_sn_full.rest AS synalog_k0,
    S_sn_full.sum AS synalog_k1
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.S_sn_delta;
CREATE TABLE synalog_home.S_sn_delta ENGINE = Memory AS WITH t_1_S_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      if(10 = 0, NULL, toInt64(intDiv(S_sn_new.rest, if(10 = 0, 1, 10)))) AS rest,
      ((((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((S_sn_new.sum) + (((S_sn_new.rest) % NULLIF(10, 0)))) * toInt8(1)) - ((toFloat64(S_sn_new.sum)) + (toFloat64(((S_sn_new.rest) % NULLIF(10, 0)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum
    FROM
      synalog_home.S_sn_new AS S_sn_new
    WHERE
      (S_sn_new.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f1.rest AS rest,
  S_MultBodyAggAux_f1.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f1 AS S_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  S_sn_back_step.rest AS rest,
  S_sn_back_step.sum AS sum
FROM
  t_0_S_sn_back_step AS S_sn_back_step
WHERE
  NOT ((if(toTypeName(S_sn_back_step.rest) LIKE '%Float%' AND CAST(S_sn_back_step.rest AS Nullable(String)) = '-0', '0', CAST(S_sn_back_step.rest AS Nullable(String))), if(toTypeName(S_sn_back_step.sum) LIKE '%Float%' AND CAST(S_sn_back_step.sum AS Nullable(String)) = '-0', '0', CAST(S_sn_back_step.sum AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    S_sn_full.rest AS synalog_k0,
    S_sn_full.sum AS synalog_k1
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_delta;

SELECT
  S_sn_full.sum AS s
FROM
  synalog_home.S_sn_full AS S_sn_full
WHERE
  (0 = S_sn_full.rest);