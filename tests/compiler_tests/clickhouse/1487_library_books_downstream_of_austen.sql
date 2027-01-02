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

DROP TABLE IF EXISTS synalog_home.Down_sn_delta;
CREATE TABLE synalog_home.Down_sn_delta ENGINE = Memory AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Down_MultBodyAggAux_f2.a AS a,
  Down_MultBodyAggAux_f2.b AS b
FROM
  t_0_Down_MultBodyAggAux_f2 AS Down_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.Down_sn_delta

DROP TABLE IF EXISTS synalog_home.Down_sn_t0;
CREATE TABLE synalog_home.Down_sn_t0 ENGINE = Memory AS SELECT
  Down_sn_delta.a AS a,
  Down_sn_delta.b AS b
FROM
  synalog_home.Down_sn_delta AS Down_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Down_sn_t0

DROP TABLE IF EXISTS synalog_home.Down_sn_t1;
CREATE TABLE synalog_home.Down_sn_t1 ENGINE = Memory AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_t0.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.Down_sn_t0 AS Down_sn_t0, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_t0.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_r1 AS (SELECT
  Down_MultBodyAggAux_f3.a AS a,
  Down_MultBodyAggAux_f3.b AS b
FROM
  t_1_Down_MultBodyAggAux_f3 AS Down_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  Down_sn_r1.a AS a,
  Down_sn_r1.b AS b
FROM
  t_0_Down_sn_r1 AS Down_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Down_sn_t1

DROP TABLE IF EXISTS synalog_home.Down_sn_t2;
CREATE TABLE synalog_home.Down_sn_t2 ENGINE = Memory AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_t1.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.Down_sn_t1 AS Down_sn_t1, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_t1.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_r2 AS (SELECT
  Down_MultBodyAggAux_f4.a AS a,
  Down_MultBodyAggAux_f4.b AS b
FROM
  t_1_Down_MultBodyAggAux_f4 AS Down_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  Down_sn_r2.a AS a,
  Down_sn_r2.b AS b
FROM
  t_0_Down_sn_r2 AS Down_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Down_sn_t2

DROP TABLE IF EXISTS synalog_home.Down_sn_t3;
CREATE TABLE synalog_home.Down_sn_t3 ENGINE = Memory AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_t2.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.Down_sn_t2 AS Down_sn_t2, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_t2.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_r3 AS (SELECT
  Down_MultBodyAggAux_f5.a AS a,
  Down_MultBodyAggAux_f5.b AS b
FROM
  t_1_Down_MultBodyAggAux_f5 AS Down_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  Down_sn_r3.a AS a,
  Down_sn_r3.b AS b
FROM
  t_0_Down_sn_r3 AS Down_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Down_sn_t3

DROP TABLE IF EXISTS synalog_home.Down_sn_t4;
CREATE TABLE synalog_home.Down_sn_t4 ENGINE = Memory AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_t3.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.Down_sn_t3 AS Down_sn_t3, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_t3.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_r4 AS (SELECT
  Down_MultBodyAggAux_f6.a AS a,
  Down_MultBodyAggAux_f6.b AS b
FROM
  t_1_Down_MultBodyAggAux_f6 AS Down_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  Down_sn_r4.a AS a,
  Down_sn_r4.b AS b
FROM
  t_0_Down_sn_r4 AS Down_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Down_sn_t4

DROP TABLE IF EXISTS synalog_home.Down_sn_t5;
CREATE TABLE synalog_home.Down_sn_t5 ENGINE = Memory AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_t4.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.Down_sn_t4 AS Down_sn_t4, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_t4.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_r5 AS (SELECT
  Down_MultBodyAggAux_f7.a AS a,
  Down_MultBodyAggAux_f7.b AS b
FROM
  t_1_Down_MultBodyAggAux_f7 AS Down_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  Down_sn_r5.a AS a,
  Down_sn_r5.b AS b
FROM
  t_0_Down_sn_r5 AS Down_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Down_sn_t5

DROP TABLE IF EXISTS synalog_home.Down_sn_full;
CREATE TABLE synalog_home.Down_sn_full ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      Down_sn_delta.a AS a,
      Down_sn_delta.b AS b
    FROM
      synalog_home.Down_sn_delta AS Down_sn_delta
   UNION ALL
  
    SELECT
      Down_sn_t1.a AS a,
      Down_sn_t1.b AS b
    FROM
      synalog_home.Down_sn_t1 AS Down_sn_t1
   UNION ALL
  
    SELECT
      Down_sn_t2.a AS a,
      Down_sn_t2.b AS b
    FROM
      synalog_home.Down_sn_t2 AS Down_sn_t2
   UNION ALL
  
    SELECT
      Down_sn_t3.a AS a,
      Down_sn_t3.b AS b
    FROM
      synalog_home.Down_sn_t3 AS Down_sn_t3
   UNION ALL
  
    SELECT
      Down_sn_t4.a AS a,
      Down_sn_t4.b AS b
    FROM
      synalog_home.Down_sn_t4 AS Down_sn_t4
   UNION ALL
  
    SELECT
      Down_sn_t5.a AS a,
      Down_sn_t5.b AS b
    FROM
      synalog_home.Down_sn_t5 AS Down_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.Down_sn_full

DROP TABLE IF EXISTS synalog_home.Down_sn_new;
CREATE TABLE synalog_home.Down_sn_new ENGINE = Memory AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_delta.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.Down_sn_delta AS Down_sn_delta, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_step AS (SELECT
  Down_MultBodyAggAux_f8.a AS a,
  Down_MultBodyAggAux_f8.b AS b
FROM
  t_1_Down_MultBodyAggAux_f8 AS Down_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Down_sn_step.a AS a,
  Down_sn_step.b AS b
FROM
  t_0_Down_sn_step AS Down_sn_step
WHERE
  NOT ((if(toTypeName(Down_sn_step.a) LIKE '%Float%' AND CAST(Down_sn_step.a AS Nullable(String)) = '-0', '0', CAST(Down_sn_step.a AS Nullable(String))), if(toTypeName(Down_sn_step.b) LIKE '%Float%' AND CAST(Down_sn_step.b AS Nullable(String)) = '-0', '0', CAST(Down_sn_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Down_sn_full.a AS synalog_k0,
    Down_sn_full.b AS synalog_k1
  FROM
    synalog_home.Down_sn_full AS Down_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Down_sn_full SELECT * FROM synalog_home.Down_sn_new;

DROP TABLE IF EXISTS synalog_home.Down_sn_delta;
CREATE TABLE synalog_home.Down_sn_delta ENGINE = Memory AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_new.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.Down_sn_new AS Down_sn_new, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_back_step AS (SELECT
  Down_MultBodyAggAux_f1.a AS a,
  Down_MultBodyAggAux_f1.b AS b
FROM
  t_1_Down_MultBodyAggAux_f1 AS Down_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Down_sn_back_step.a AS a,
  Down_sn_back_step.b AS b
FROM
  t_0_Down_sn_back_step AS Down_sn_back_step
WHERE
  NOT ((if(toTypeName(Down_sn_back_step.a) LIKE '%Float%' AND CAST(Down_sn_back_step.a AS Nullable(String)) = '-0', '0', CAST(Down_sn_back_step.a AS Nullable(String))), if(toTypeName(Down_sn_back_step.b) LIKE '%Float%' AND CAST(Down_sn_back_step.b AS Nullable(String)) = '-0', '0', CAST(Down_sn_back_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Down_sn_full.a AS synalog_k0,
    Down_sn_full.b AS synalog_k1
  FROM
    synalog_home.Down_sn_full AS Down_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Down_sn_full SELECT * FROM synalog_home.Down_sn_delta;

DROP TABLE IF EXISTS synalog_home.Down_sn_new;
CREATE TABLE synalog_home.Down_sn_new ENGINE = Memory AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_delta.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.Down_sn_delta AS Down_sn_delta, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_step AS (SELECT
  Down_MultBodyAggAux_f8.a AS a,
  Down_MultBodyAggAux_f8.b AS b
FROM
  t_1_Down_MultBodyAggAux_f8 AS Down_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Down_sn_step.a AS a,
  Down_sn_step.b AS b
FROM
  t_0_Down_sn_step AS Down_sn_step
WHERE
  NOT ((if(toTypeName(Down_sn_step.a) LIKE '%Float%' AND CAST(Down_sn_step.a AS Nullable(String)) = '-0', '0', CAST(Down_sn_step.a AS Nullable(String))), if(toTypeName(Down_sn_step.b) LIKE '%Float%' AND CAST(Down_sn_step.b AS Nullable(String)) = '-0', '0', CAST(Down_sn_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Down_sn_full.a AS synalog_k0,
    Down_sn_full.b AS synalog_k1
  FROM
    synalog_home.Down_sn_full AS Down_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Down_sn_full SELECT * FROM synalog_home.Down_sn_new;

DROP TABLE IF EXISTS synalog_home.Down_sn_delta;
CREATE TABLE synalog_home.Down_sn_delta ENGINE = Memory AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_new.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.Down_sn_new AS Down_sn_new, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_back_step AS (SELECT
  Down_MultBodyAggAux_f1.a AS a,
  Down_MultBodyAggAux_f1.b AS b
FROM
  t_1_Down_MultBodyAggAux_f1 AS Down_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Down_sn_back_step.a AS a,
  Down_sn_back_step.b AS b
FROM
  t_0_Down_sn_back_step AS Down_sn_back_step
WHERE
  NOT ((if(toTypeName(Down_sn_back_step.a) LIKE '%Float%' AND CAST(Down_sn_back_step.a AS Nullable(String)) = '-0', '0', CAST(Down_sn_back_step.a AS Nullable(String))), if(toTypeName(Down_sn_back_step.b) LIKE '%Float%' AND CAST(Down_sn_back_step.b AS Nullable(String)) = '-0', '0', CAST(Down_sn_back_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Down_sn_full.a AS synalog_k0,
    Down_sn_full.b AS synalog_k1
  FROM
    synalog_home.Down_sn_full AS Down_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Down_sn_full SELECT * FROM synalog_home.Down_sn_delta;

DROP TABLE IF EXISTS synalog_home.Down_sn_new;
CREATE TABLE synalog_home.Down_sn_new ENGINE = Memory AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_delta.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.Down_sn_delta AS Down_sn_delta, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_step AS (SELECT
  Down_MultBodyAggAux_f8.a AS a,
  Down_MultBodyAggAux_f8.b AS b
FROM
  t_1_Down_MultBodyAggAux_f8 AS Down_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Down_sn_step.a AS a,
  Down_sn_step.b AS b
FROM
  t_0_Down_sn_step AS Down_sn_step
WHERE
  NOT ((if(toTypeName(Down_sn_step.a) LIKE '%Float%' AND CAST(Down_sn_step.a AS Nullable(String)) = '-0', '0', CAST(Down_sn_step.a AS Nullable(String))), if(toTypeName(Down_sn_step.b) LIKE '%Float%' AND CAST(Down_sn_step.b AS Nullable(String)) = '-0', '0', CAST(Down_sn_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Down_sn_full.a AS synalog_k0,
    Down_sn_full.b AS synalog_k1
  FROM
    synalog_home.Down_sn_full AS Down_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Down_sn_full SELECT * FROM synalog_home.Down_sn_new;

DROP TABLE IF EXISTS synalog_home.Down_sn_delta;
CREATE TABLE synalog_home.Down_sn_delta ENGINE = Memory AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_new.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.Down_sn_new AS Down_sn_new, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_back_step AS (SELECT
  Down_MultBodyAggAux_f1.a AS a,
  Down_MultBodyAggAux_f1.b AS b
FROM
  t_1_Down_MultBodyAggAux_f1 AS Down_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Down_sn_back_step.a AS a,
  Down_sn_back_step.b AS b
FROM
  t_0_Down_sn_back_step AS Down_sn_back_step
WHERE
  NOT ((if(toTypeName(Down_sn_back_step.a) LIKE '%Float%' AND CAST(Down_sn_back_step.a AS Nullable(String)) = '-0', '0', CAST(Down_sn_back_step.a AS Nullable(String))), if(toTypeName(Down_sn_back_step.b) LIKE '%Float%' AND CAST(Down_sn_back_step.b AS Nullable(String)) = '-0', '0', CAST(Down_sn_back_step.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Down_sn_full.a AS synalog_k0,
    Down_sn_full.b AS synalog_k1
  FROM
    synalog_home.Down_sn_full AS Down_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Down_sn_full SELECT * FROM synalog_home.Down_sn_delta;

WITH t_0_Book AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'The Hobbit' AS title,
      'tolkien' AS author,
      1937 AS year
   UNION ALL
  
    SELECT
      2 AS id,
      'The Fellowship' AS title,
      'tolkien' AS author,
      1954 AS year
   UNION ALL
  
    SELECT
      3 AS id,
      'The Two Towers' AS title,
      'tolkien' AS author,
      1954 AS year
   UNION ALL
  
    SELECT
      4 AS id,
      'Dune' AS title,
      'herbert' AS author,
      1965 AS year
   UNION ALL
  
    SELECT
      5 AS id,
      'Dune Messiah' AS title,
      'herbert' AS author,
      1969 AS year
   UNION ALL
  
    SELECT
      6 AS id,
      'Emma' AS title,
      'austen' AS author,
      1815 AS year
   UNION ALL
  
    SELECT
      7 AS id,
      'Persuasion' AS title,
      'austen' AS author,
      1817 AS year
   UNION ALL
  
    SELECT
      8 AS id,
      'Neuromancer' AS title,
      'gibson' AS author,
      1984 AS year
   UNION ALL
  
    SELECT
      9 AS id,
      'Count Zero' AS title,
      'gibson' AS author,
      1986 AS year
   UNION ALL
  
    SELECT
      10 AS id,
      'Foundation' AS title,
      'asimov' AS author,
      1951 AS year
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Book.title AS title
FROM
  synalog_home.Down_sn_full AS Down_sn_full, t_0_Book AS Book
WHERE
  ('austen' = Down_sn_full.a) AND
  (Book.author = Down_sn_full.b) ORDER BY title;