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

DROP TABLE IF EXISTS synalog_home.P_sn_delta;
CREATE TABLE synalog_home.P_sn_delta ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      t_1_E.a AS s,
      t_1_E.b AS t
    FROM
      t_2_E AS t_1_E
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P_MultBodyAggAux_f2.s AS s,
  P_MultBodyAggAux_f2.t AS t
FROM
  t_0_P_MultBodyAggAux_f2 AS P_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.P_sn_delta

DROP TABLE IF EXISTS synalog_home.P_sn_t0;
CREATE TABLE synalog_home.P_sn_t0 ENGINE = Memory AS SELECT
  P_sn_delta.s AS s,
  P_sn_delta.t AS t
FROM
  synalog_home.P_sn_delta AS P_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.P_sn_t0

DROP TABLE IF EXISTS synalog_home.P_sn_t1;
CREATE TABLE synalog_home.P_sn_t1 ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_P_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      P_sn_t0.s AS s,
      E.b AS t
    FROM
      synalog_home.P_sn_t0 AS P_sn_t0, t_2_E AS E
    WHERE
      (E.a = P_sn_t0.t)
   UNION ALL
  
    SELECT
      t_2_E.a AS s,
      t_2_E.b AS t
    FROM
      t_2_E
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_r1 AS (SELECT
  P_MultBodyAggAux_f3.s AS s,
  P_MultBodyAggAux_f3.t AS t
FROM
  t_1_P_MultBodyAggAux_f3 AS P_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  P_sn_r1.s AS s,
  P_sn_r1.t AS t
FROM
  t_0_P_sn_r1 AS P_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.P_sn_t1

DROP TABLE IF EXISTS synalog_home.P_sn_t2;
CREATE TABLE synalog_home.P_sn_t2 ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_P_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      P_sn_t1.s AS s,
      E.b AS t
    FROM
      synalog_home.P_sn_t1 AS P_sn_t1, t_2_E AS E
    WHERE
      (E.a = P_sn_t1.t)
   UNION ALL
  
    SELECT
      t_2_E.a AS s,
      t_2_E.b AS t
    FROM
      t_2_E
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_r2 AS (SELECT
  P_MultBodyAggAux_f4.s AS s,
  P_MultBodyAggAux_f4.t AS t
FROM
  t_1_P_MultBodyAggAux_f4 AS P_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  P_sn_r2.s AS s,
  P_sn_r2.t AS t
FROM
  t_0_P_sn_r2 AS P_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.P_sn_t2

DROP TABLE IF EXISTS synalog_home.P_sn_t3;
CREATE TABLE synalog_home.P_sn_t3 ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_P_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      P_sn_t2.s AS s,
      E.b AS t
    FROM
      synalog_home.P_sn_t2 AS P_sn_t2, t_2_E AS E
    WHERE
      (E.a = P_sn_t2.t)
   UNION ALL
  
    SELECT
      t_2_E.a AS s,
      t_2_E.b AS t
    FROM
      t_2_E
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_r3 AS (SELECT
  P_MultBodyAggAux_f5.s AS s,
  P_MultBodyAggAux_f5.t AS t
FROM
  t_1_P_MultBodyAggAux_f5 AS P_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  P_sn_r3.s AS s,
  P_sn_r3.t AS t
FROM
  t_0_P_sn_r3 AS P_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.P_sn_t3

DROP TABLE IF EXISTS synalog_home.P_sn_t4;
CREATE TABLE synalog_home.P_sn_t4 ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_P_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      P_sn_t3.s AS s,
      E.b AS t
    FROM
      synalog_home.P_sn_t3 AS P_sn_t3, t_2_E AS E
    WHERE
      (E.a = P_sn_t3.t)
   UNION ALL
  
    SELECT
      t_2_E.a AS s,
      t_2_E.b AS t
    FROM
      t_2_E
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_r4 AS (SELECT
  P_MultBodyAggAux_f6.s AS s,
  P_MultBodyAggAux_f6.t AS t
FROM
  t_1_P_MultBodyAggAux_f6 AS P_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  P_sn_r4.s AS s,
  P_sn_r4.t AS t
FROM
  t_0_P_sn_r4 AS P_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.P_sn_t4

DROP TABLE IF EXISTS synalog_home.P_sn_t5;
CREATE TABLE synalog_home.P_sn_t5 ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_P_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      P_sn_t4.s AS s,
      E.b AS t
    FROM
      synalog_home.P_sn_t4 AS P_sn_t4, t_2_E AS E
    WHERE
      (E.a = P_sn_t4.t)
   UNION ALL
  
    SELECT
      t_2_E.a AS s,
      t_2_E.b AS t
    FROM
      t_2_E
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_r5 AS (SELECT
  P_MultBodyAggAux_f7.s AS s,
  P_MultBodyAggAux_f7.t AS t
FROM
  t_1_P_MultBodyAggAux_f7 AS P_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  P_sn_r5.s AS s,
  P_sn_r5.t AS t
FROM
  t_0_P_sn_r5 AS P_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.P_sn_t5

DROP TABLE IF EXISTS synalog_home.P_sn_full;
CREATE TABLE synalog_home.P_sn_full ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      P_sn_delta.s AS s,
      P_sn_delta.t AS t
    FROM
      synalog_home.P_sn_delta AS P_sn_delta
   UNION ALL
  
    SELECT
      P_sn_t1.s AS s,
      P_sn_t1.t AS t
    FROM
      synalog_home.P_sn_t1 AS P_sn_t1
   UNION ALL
  
    SELECT
      P_sn_t2.s AS s,
      P_sn_t2.t AS t
    FROM
      synalog_home.P_sn_t2 AS P_sn_t2
   UNION ALL
  
    SELECT
      P_sn_t3.s AS s,
      P_sn_t3.t AS t
    FROM
      synalog_home.P_sn_t3 AS P_sn_t3
   UNION ALL
  
    SELECT
      P_sn_t4.s AS s,
      P_sn_t4.t AS t
    FROM
      synalog_home.P_sn_t4 AS P_sn_t4
   UNION ALL
  
    SELECT
      P_sn_t5.s AS s,
      P_sn_t5.t AS t
    FROM
      synalog_home.P_sn_t5 AS P_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.P_sn_full

DROP TABLE IF EXISTS synalog_home.P_sn_new;
CREATE TABLE synalog_home.P_sn_new ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_P_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      P_sn_delta.s AS s,
      E.b AS t
    FROM
      synalog_home.P_sn_delta AS P_sn_delta, t_2_E AS E
    WHERE
      (E.a = P_sn_delta.t)
   UNION ALL
  
    SELECT
      t_2_E.a AS s,
      t_2_E.b AS t
    FROM
      t_2_E
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_step AS (SELECT
  P_MultBodyAggAux_f8.s AS s,
  P_MultBodyAggAux_f8.t AS t
FROM
  t_1_P_MultBodyAggAux_f8 AS P_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  P_sn_step.s AS s,
  P_sn_step.t AS t
FROM
  t_0_P_sn_step AS P_sn_step
WHERE
  NOT ((if(toTypeName(P_sn_step.s) LIKE '%Float%' AND CAST(P_sn_step.s AS Nullable(String)) = '-0', '0', CAST(P_sn_step.s AS Nullable(String))), if(toTypeName(P_sn_step.t) LIKE '%Float%' AND CAST(P_sn_step.t AS Nullable(String)) = '-0', '0', CAST(P_sn_step.t AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    P_sn_full.s AS synalog_k0,
    P_sn_full.t AS synalog_k1
  FROM
    synalog_home.P_sn_full AS P_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.P_sn_full SELECT * FROM synalog_home.P_sn_new;

DROP TABLE IF EXISTS synalog_home.P_sn_delta;
CREATE TABLE synalog_home.P_sn_delta ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_P_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      P_sn_new.s AS s,
      E.b AS t
    FROM
      synalog_home.P_sn_new AS P_sn_new, t_2_E AS E
    WHERE
      (E.a = P_sn_new.t)
   UNION ALL
  
    SELECT
      t_2_E.a AS s,
      t_2_E.b AS t
    FROM
      t_2_E
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_back_step AS (SELECT
  P_MultBodyAggAux_f1.s AS s,
  P_MultBodyAggAux_f1.t AS t
FROM
  t_1_P_MultBodyAggAux_f1 AS P_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  P_sn_back_step.s AS s,
  P_sn_back_step.t AS t
FROM
  t_0_P_sn_back_step AS P_sn_back_step
WHERE
  NOT ((if(toTypeName(P_sn_back_step.s) LIKE '%Float%' AND CAST(P_sn_back_step.s AS Nullable(String)) = '-0', '0', CAST(P_sn_back_step.s AS Nullable(String))), if(toTypeName(P_sn_back_step.t) LIKE '%Float%' AND CAST(P_sn_back_step.t AS Nullable(String)) = '-0', '0', CAST(P_sn_back_step.t AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    P_sn_full.s AS synalog_k0,
    P_sn_full.t AS synalog_k1
  FROM
    synalog_home.P_sn_full AS P_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.P_sn_full SELECT * FROM synalog_home.P_sn_delta;

DROP TABLE IF EXISTS synalog_home.P_sn_new;
CREATE TABLE synalog_home.P_sn_new ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_P_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      P_sn_delta.s AS s,
      E.b AS t
    FROM
      synalog_home.P_sn_delta AS P_sn_delta, t_2_E AS E
    WHERE
      (E.a = P_sn_delta.t)
   UNION ALL
  
    SELECT
      t_2_E.a AS s,
      t_2_E.b AS t
    FROM
      t_2_E
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_step AS (SELECT
  P_MultBodyAggAux_f8.s AS s,
  P_MultBodyAggAux_f8.t AS t
FROM
  t_1_P_MultBodyAggAux_f8 AS P_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  P_sn_step.s AS s,
  P_sn_step.t AS t
FROM
  t_0_P_sn_step AS P_sn_step
WHERE
  NOT ((if(toTypeName(P_sn_step.s) LIKE '%Float%' AND CAST(P_sn_step.s AS Nullable(String)) = '-0', '0', CAST(P_sn_step.s AS Nullable(String))), if(toTypeName(P_sn_step.t) LIKE '%Float%' AND CAST(P_sn_step.t AS Nullable(String)) = '-0', '0', CAST(P_sn_step.t AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    P_sn_full.s AS synalog_k0,
    P_sn_full.t AS synalog_k1
  FROM
    synalog_home.P_sn_full AS P_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.P_sn_full SELECT * FROM synalog_home.P_sn_new;

DROP TABLE IF EXISTS synalog_home.P_sn_delta;
CREATE TABLE synalog_home.P_sn_delta ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_P_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      P_sn_new.s AS s,
      E.b AS t
    FROM
      synalog_home.P_sn_new AS P_sn_new, t_2_E AS E
    WHERE
      (E.a = P_sn_new.t)
   UNION ALL
  
    SELECT
      t_2_E.a AS s,
      t_2_E.b AS t
    FROM
      t_2_E
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_back_step AS (SELECT
  P_MultBodyAggAux_f1.s AS s,
  P_MultBodyAggAux_f1.t AS t
FROM
  t_1_P_MultBodyAggAux_f1 AS P_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  P_sn_back_step.s AS s,
  P_sn_back_step.t AS t
FROM
  t_0_P_sn_back_step AS P_sn_back_step
WHERE
  NOT ((if(toTypeName(P_sn_back_step.s) LIKE '%Float%' AND CAST(P_sn_back_step.s AS Nullable(String)) = '-0', '0', CAST(P_sn_back_step.s AS Nullable(String))), if(toTypeName(P_sn_back_step.t) LIKE '%Float%' AND CAST(P_sn_back_step.t AS Nullable(String)) = '-0', '0', CAST(P_sn_back_step.t AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    P_sn_full.s AS synalog_k0,
    P_sn_full.t AS synalog_k1
  FROM
    synalog_home.P_sn_full AS P_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.P_sn_full SELECT * FROM synalog_home.P_sn_delta;

DROP TABLE IF EXISTS synalog_home.P_sn_new;
CREATE TABLE synalog_home.P_sn_new ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_P_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      P_sn_delta.s AS s,
      E.b AS t
    FROM
      synalog_home.P_sn_delta AS P_sn_delta, t_2_E AS E
    WHERE
      (E.a = P_sn_delta.t)
   UNION ALL
  
    SELECT
      t_2_E.a AS s,
      t_2_E.b AS t
    FROM
      t_2_E
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_step AS (SELECT
  P_MultBodyAggAux_f8.s AS s,
  P_MultBodyAggAux_f8.t AS t
FROM
  t_1_P_MultBodyAggAux_f8 AS P_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  P_sn_step.s AS s,
  P_sn_step.t AS t
FROM
  t_0_P_sn_step AS P_sn_step
WHERE
  NOT ((if(toTypeName(P_sn_step.s) LIKE '%Float%' AND CAST(P_sn_step.s AS Nullable(String)) = '-0', '0', CAST(P_sn_step.s AS Nullable(String))), if(toTypeName(P_sn_step.t) LIKE '%Float%' AND CAST(P_sn_step.t AS Nullable(String)) = '-0', '0', CAST(P_sn_step.t AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    P_sn_full.s AS synalog_k0,
    P_sn_full.t AS synalog_k1
  FROM
    synalog_home.P_sn_full AS P_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.P_sn_full SELECT * FROM synalog_home.P_sn_new;

WITH t_1_L AS (SELECT
  P_sn_full.s AS s,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [if(count() = 0, NULL, arraySort(arrayMap(t -> t.1, groupUniqArray(tuple(P_sn_full.t)))))]), 1) AS Variant(Array(Nullable(String)))) AS l
FROM
  synalog_home.P_sn_full AS P_sn_full
GROUP BY 1)
SELECT
  t_0_L.s AS s,
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1) AS n
FROM
  t_1_L AS t_0_L ORDER BY s;