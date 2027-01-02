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

DROP TABLE IF EXISTS synalog_home.R_sn_delta;
CREATE TABLE synalog_home.R_sn_delta ENGINE = Memory AS WITH t_0_R_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  R_MultBodyAggAux_f2.x AS x
FROM
  t_0_R_MultBodyAggAux_f2 AS R_MultBodyAggAux_f2
GROUP BY 1;

-- Interacting with table synalog_home.R_sn_delta

DROP TABLE IF EXISTS synalog_home.R_sn_t0;
CREATE TABLE synalog_home.R_sn_t0 ENGINE = Memory AS SELECT
  R_sn_delta.x AS x
FROM
  synalog_home.R_sn_delta AS R_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.R_sn_t0

DROP TABLE IF EXISTS synalog_home.R_sn_t1;
CREATE TABLE synalog_home.R_sn_t1 ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.R_sn_t0 AS R_sn_t0, t_2_E AS E
    WHERE
      (E.a = R_sn_t0.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_r1 AS (SELECT
  R_MultBodyAggAux_f3.x AS x
FROM
  t_1_R_MultBodyAggAux_f3 AS R_MultBodyAggAux_f3
GROUP BY 1)
SELECT
  R_sn_r1.x AS x
FROM
  t_0_R_sn_r1 AS R_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.R_sn_t1

DROP TABLE IF EXISTS synalog_home.R_sn_t2;
CREATE TABLE synalog_home.R_sn_t2 ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.R_sn_t1 AS R_sn_t1, t_2_E AS E
    WHERE
      (E.a = R_sn_t1.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_r2 AS (SELECT
  R_MultBodyAggAux_f4.x AS x
FROM
  t_1_R_MultBodyAggAux_f4 AS R_MultBodyAggAux_f4
GROUP BY 1)
SELECT
  R_sn_r2.x AS x
FROM
  t_0_R_sn_r2 AS R_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.R_sn_t2

DROP TABLE IF EXISTS synalog_home.R_sn_t3;
CREATE TABLE synalog_home.R_sn_t3 ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.R_sn_t2 AS R_sn_t2, t_2_E AS E
    WHERE
      (E.a = R_sn_t2.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_r3 AS (SELECT
  R_MultBodyAggAux_f5.x AS x
FROM
  t_1_R_MultBodyAggAux_f5 AS R_MultBodyAggAux_f5
GROUP BY 1)
SELECT
  R_sn_r3.x AS x
FROM
  t_0_R_sn_r3 AS R_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.R_sn_t3

DROP TABLE IF EXISTS synalog_home.R_sn_full;
CREATE TABLE synalog_home.R_sn_full ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      R_sn_delta.x AS x
    FROM
      synalog_home.R_sn_delta AS R_sn_delta
   UNION ALL
  
    SELECT
      R_sn_t1.x AS x
    FROM
      synalog_home.R_sn_t1 AS R_sn_t1
   UNION ALL
  
    SELECT
      R_sn_t2.x AS x
    FROM
      synalog_home.R_sn_t2 AS R_sn_t2
   UNION ALL
  
    SELECT
      R_sn_t3.x AS x
    FROM
      synalog_home.R_sn_t3 AS R_sn_t3
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.R_sn_full

DROP TABLE IF EXISTS synalog_home.S_sn_delta;
CREATE TABLE synalog_home.S_sn_delta ENGINE = Memory AS WITH t_0_S_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      3 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  S_MultBodyAggAux_f8.x AS x
FROM
  t_0_S_MultBodyAggAux_f8 AS S_MultBodyAggAux_f8
GROUP BY 1;

-- Interacting with table synalog_home.S_sn_delta

DROP TABLE IF EXISTS synalog_home.S_sn_t0;
CREATE TABLE synalog_home.S_sn_t0 ENGINE = Memory AS SELECT
  S_sn_delta.x AS x
FROM
  synalog_home.S_sn_delta AS S_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.S_sn_t0

DROP TABLE IF EXISTS synalog_home.S_sn_t1;
CREATE TABLE synalog_home.S_sn_t1 ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.S_sn_t0 AS S_sn_t0, t_2_E AS E
    WHERE
      (E.b = S_sn_t0.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r1 AS (SELECT
  S_MultBodyAggAux_f9.x AS x
FROM
  t_1_S_MultBodyAggAux_f9 AS S_MultBodyAggAux_f9
GROUP BY 1)
SELECT
  S_sn_r1.x AS x
FROM
  t_0_S_sn_r1 AS S_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.S_sn_t1

DROP TABLE IF EXISTS synalog_home.S_sn_t2;
CREATE TABLE synalog_home.S_sn_t2 ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f10 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.S_sn_t1 AS S_sn_t1, t_2_E AS E
    WHERE
      (E.b = S_sn_t1.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r2 AS (SELECT
  S_MultBodyAggAux_f10.x AS x
FROM
  t_1_S_MultBodyAggAux_f10 AS S_MultBodyAggAux_f10
GROUP BY 1)
SELECT
  S_sn_r2.x AS x
FROM
  t_0_S_sn_r2 AS S_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.S_sn_t2

DROP TABLE IF EXISTS synalog_home.S_sn_t3;
CREATE TABLE synalog_home.S_sn_t3 ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f11 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.S_sn_t2 AS S_sn_t2, t_2_E AS E
    WHERE
      (E.b = S_sn_t2.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r3 AS (SELECT
  S_MultBodyAggAux_f11.x AS x
FROM
  t_1_S_MultBodyAggAux_f11 AS S_MultBodyAggAux_f11
GROUP BY 1)
SELECT
  S_sn_r3.x AS x
FROM
  t_0_S_sn_r3 AS S_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.S_sn_t3

DROP TABLE IF EXISTS synalog_home.S_sn_full;
CREATE TABLE synalog_home.S_sn_full ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      S_sn_delta.x AS x
    FROM
      synalog_home.S_sn_delta AS S_sn_delta
   UNION ALL
  
    SELECT
      S_sn_t1.x AS x
    FROM
      synalog_home.S_sn_t1 AS S_sn_t1
   UNION ALL
  
    SELECT
      S_sn_t2.x AS x
    FROM
      synalog_home.S_sn_t2 AS S_sn_t2
   UNION ALL
  
    SELECT
      S_sn_t3.x AS x
    FROM
      synalog_home.S_sn_t3 AS S_sn_t3
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.S_sn_full

DROP TABLE IF EXISTS synalog_home.R_sn_new;
CREATE TABLE synalog_home.R_sn_new ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.R_sn_delta AS R_sn_delta, t_2_E AS E
    WHERE
      (E.a = R_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_step AS (SELECT
  R_MultBodyAggAux_f6.x AS x
FROM
  t_1_R_MultBodyAggAux_f6 AS R_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  R_sn_step.x AS x
FROM
  t_0_R_sn_step AS R_sn_step
WHERE
  NOT (if(toTypeName(R_sn_step.x) LIKE '%Float%' AND CAST(R_sn_step.x AS Nullable(String)) = '-0', '0', CAST(R_sn_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    R_sn_full.x AS synalog_k0
  FROM
    synalog_home.R_sn_full AS R_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.R_sn_full SELECT * FROM synalog_home.R_sn_new;

DROP TABLE IF EXISTS synalog_home.R_sn_delta;
CREATE TABLE synalog_home.R_sn_delta ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.R_sn_new AS R_sn_new, t_2_E AS E
    WHERE
      (E.a = R_sn_new.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_back_step AS (SELECT
  R_MultBodyAggAux_f1.x AS x
FROM
  t_1_R_MultBodyAggAux_f1 AS R_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  R_sn_back_step.x AS x
FROM
  t_0_R_sn_back_step AS R_sn_back_step
WHERE
  NOT (if(toTypeName(R_sn_back_step.x) LIKE '%Float%' AND CAST(R_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(R_sn_back_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    R_sn_full.x AS synalog_k0
  FROM
    synalog_home.R_sn_full AS R_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.R_sn_full SELECT * FROM synalog_home.R_sn_delta;

DROP TABLE IF EXISTS synalog_home.R_sn_new;
CREATE TABLE synalog_home.R_sn_new ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.R_sn_delta AS R_sn_delta, t_2_E AS E
    WHERE
      (E.a = R_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_step AS (SELECT
  R_MultBodyAggAux_f6.x AS x
FROM
  t_1_R_MultBodyAggAux_f6 AS R_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  R_sn_step.x AS x
FROM
  t_0_R_sn_step AS R_sn_step
WHERE
  NOT (if(toTypeName(R_sn_step.x) LIKE '%Float%' AND CAST(R_sn_step.x AS Nullable(String)) = '-0', '0', CAST(R_sn_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    R_sn_full.x AS synalog_k0
  FROM
    synalog_home.R_sn_full AS R_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.R_sn_full SELECT * FROM synalog_home.R_sn_new;

DROP TABLE IF EXISTS synalog_home.R_sn_delta;
CREATE TABLE synalog_home.R_sn_delta ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.R_sn_new AS R_sn_new, t_2_E AS E
    WHERE
      (E.a = R_sn_new.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_back_step AS (SELECT
  R_MultBodyAggAux_f1.x AS x
FROM
  t_1_R_MultBodyAggAux_f1 AS R_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  R_sn_back_step.x AS x
FROM
  t_0_R_sn_back_step AS R_sn_back_step
WHERE
  NOT (if(toTypeName(R_sn_back_step.x) LIKE '%Float%' AND CAST(R_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(R_sn_back_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    R_sn_full.x AS synalog_k0
  FROM
    synalog_home.R_sn_full AS R_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.R_sn_full SELECT * FROM synalog_home.R_sn_delta;

DROP TABLE IF EXISTS synalog_home.R_sn_new;
CREATE TABLE synalog_home.R_sn_new ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.R_sn_delta AS R_sn_delta, t_2_E AS E
    WHERE
      (E.a = R_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_step AS (SELECT
  R_MultBodyAggAux_f6.x AS x
FROM
  t_1_R_MultBodyAggAux_f6 AS R_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  R_sn_step.x AS x
FROM
  t_0_R_sn_step AS R_sn_step
WHERE
  NOT (if(toTypeName(R_sn_step.x) LIKE '%Float%' AND CAST(R_sn_step.x AS Nullable(String)) = '-0', '0', CAST(R_sn_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    R_sn_full.x AS synalog_k0
  FROM
    synalog_home.R_sn_full AS R_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.R_sn_full SELECT * FROM synalog_home.R_sn_new;

DROP TABLE IF EXISTS synalog_home.S_sn_new;
CREATE TABLE synalog_home.S_sn_new ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f12 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.S_sn_delta AS S_sn_delta, t_2_E AS E
    WHERE
      (E.b = S_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f12.x AS x
FROM
  t_1_S_MultBodyAggAux_f12 AS S_MultBodyAggAux_f12
GROUP BY 1)
SELECT
  S_sn_step.x AS x
FROM
  t_0_S_sn_step AS S_sn_step
WHERE
  NOT (if(toTypeName(S_sn_step.x) LIKE '%Float%' AND CAST(S_sn_step.x AS Nullable(String)) = '-0', '0', CAST(S_sn_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    S_sn_full.x AS synalog_k0
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.S_sn_delta;
CREATE TABLE synalog_home.S_sn_delta ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.S_sn_new AS S_sn_new, t_2_E AS E
    WHERE
      (E.b = S_sn_new.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f7.x AS x
FROM
  t_1_S_MultBodyAggAux_f7 AS S_MultBodyAggAux_f7
GROUP BY 1)
SELECT
  S_sn_back_step.x AS x
FROM
  t_0_S_sn_back_step AS S_sn_back_step
WHERE
  NOT (if(toTypeName(S_sn_back_step.x) LIKE '%Float%' AND CAST(S_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(S_sn_back_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    S_sn_full.x AS synalog_k0
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_delta;

DROP TABLE IF EXISTS synalog_home.S_sn_new;
CREATE TABLE synalog_home.S_sn_new ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f12 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.S_sn_delta AS S_sn_delta, t_2_E AS E
    WHERE
      (E.b = S_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f12.x AS x
FROM
  t_1_S_MultBodyAggAux_f12 AS S_MultBodyAggAux_f12
GROUP BY 1)
SELECT
  S_sn_step.x AS x
FROM
  t_0_S_sn_step AS S_sn_step
WHERE
  NOT (if(toTypeName(S_sn_step.x) LIKE '%Float%' AND CAST(S_sn_step.x AS Nullable(String)) = '-0', '0', CAST(S_sn_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    S_sn_full.x AS synalog_k0
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.S_sn_delta;
CREATE TABLE synalog_home.S_sn_delta ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.S_sn_new AS S_sn_new, t_2_E AS E
    WHERE
      (E.b = S_sn_new.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f7.x AS x
FROM
  t_1_S_MultBodyAggAux_f7 AS S_MultBodyAggAux_f7
GROUP BY 1)
SELECT
  S_sn_back_step.x AS x
FROM
  t_0_S_sn_back_step AS S_sn_back_step
WHERE
  NOT (if(toTypeName(S_sn_back_step.x) LIKE '%Float%' AND CAST(S_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(S_sn_back_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    S_sn_full.x AS synalog_k0
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_delta;

DROP TABLE IF EXISTS synalog_home.S_sn_new;
CREATE TABLE synalog_home.S_sn_new ENGINE = Memory AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f12 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.S_sn_delta AS S_sn_delta, t_2_E AS E
    WHERE
      (E.b = S_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f12.x AS x
FROM
  t_1_S_MultBodyAggAux_f12 AS S_MultBodyAggAux_f12
GROUP BY 1)
SELECT
  S_sn_step.x AS x
FROM
  t_0_S_sn_step AS S_sn_step
WHERE
  NOT (if(toTypeName(S_sn_step.x) LIKE '%Float%' AND CAST(S_sn_step.x AS Nullable(String)) = '-0', '0', CAST(S_sn_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    S_sn_full.x AS synalog_k0
  FROM
    synalog_home.S_sn_full AS S_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.S_sn_full SELECT * FROM synalog_home.S_sn_new;

SELECT
  R_sn_full.x AS x
FROM
  synalog_home.R_sn_full AS R_sn_full, synalog_home.S_sn_full AS S_sn_full
WHERE
  (R_sn_full.x > 2) AND
  (S_sn_full.x = R_sn_full.x);