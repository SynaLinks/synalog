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

DROP TABLE IF EXISTS synalog_home.After_sn_delta;
CREATE TABLE synalog_home.After_sn_delta ENGINE = Memory AS WITH t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_0_After_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      t_1_Sequel.book AS book,
      t_1_Sequel.next AS next
    FROM
      t_2_Sequel AS t_1_Sequel
  
) AS UNUSED_TABLE_NAME  )
SELECT
  After_MultBodyAggAux_f2.book AS book,
  After_MultBodyAggAux_f2.next AS next
FROM
  t_0_After_MultBodyAggAux_f2 AS After_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.After_sn_delta

DROP TABLE IF EXISTS synalog_home.After_sn_t0;
CREATE TABLE synalog_home.After_sn_t0 ENGINE = Memory AS SELECT
  After_sn_delta.book AS book,
  After_sn_delta.next AS next
FROM
  synalog_home.After_sn_delta AS After_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.After_sn_t0

DROP TABLE IF EXISTS synalog_home.After_sn_t1;
CREATE TABLE synalog_home.After_sn_t1 ENGINE = Memory AS WITH t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_1_After_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      After_sn_t0.book AS book,
      Sequel.next AS next
    FROM
      synalog_home.After_sn_t0 AS After_sn_t0, t_2_Sequel AS Sequel
    WHERE
      (Sequel.book = After_sn_t0.next)
   UNION ALL
  
    SELECT
      t_2_Sequel.book AS book,
      t_2_Sequel.next AS next
    FROM
      t_2_Sequel
  
) AS UNUSED_TABLE_NAME  ),
t_0_After_sn_r1 AS (SELECT
  After_MultBodyAggAux_f3.book AS book,
  After_MultBodyAggAux_f3.next AS next
FROM
  t_1_After_MultBodyAggAux_f3 AS After_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  After_sn_r1.book AS book,
  After_sn_r1.next AS next
FROM
  t_0_After_sn_r1 AS After_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.After_sn_t1

DROP TABLE IF EXISTS synalog_home.After_sn_t2;
CREATE TABLE synalog_home.After_sn_t2 ENGINE = Memory AS WITH t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_1_After_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      After_sn_t1.book AS book,
      Sequel.next AS next
    FROM
      synalog_home.After_sn_t1 AS After_sn_t1, t_2_Sequel AS Sequel
    WHERE
      (Sequel.book = After_sn_t1.next)
   UNION ALL
  
    SELECT
      t_2_Sequel.book AS book,
      t_2_Sequel.next AS next
    FROM
      t_2_Sequel
  
) AS UNUSED_TABLE_NAME  ),
t_0_After_sn_r2 AS (SELECT
  After_MultBodyAggAux_f4.book AS book,
  After_MultBodyAggAux_f4.next AS next
FROM
  t_1_After_MultBodyAggAux_f4 AS After_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  After_sn_r2.book AS book,
  After_sn_r2.next AS next
FROM
  t_0_After_sn_r2 AS After_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.After_sn_t2

DROP TABLE IF EXISTS synalog_home.After_sn_t3;
CREATE TABLE synalog_home.After_sn_t3 ENGINE = Memory AS WITH t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_1_After_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      After_sn_t2.book AS book,
      Sequel.next AS next
    FROM
      synalog_home.After_sn_t2 AS After_sn_t2, t_2_Sequel AS Sequel
    WHERE
      (Sequel.book = After_sn_t2.next)
   UNION ALL
  
    SELECT
      t_2_Sequel.book AS book,
      t_2_Sequel.next AS next
    FROM
      t_2_Sequel
  
) AS UNUSED_TABLE_NAME  ),
t_0_After_sn_r3 AS (SELECT
  After_MultBodyAggAux_f5.book AS book,
  After_MultBodyAggAux_f5.next AS next
FROM
  t_1_After_MultBodyAggAux_f5 AS After_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  After_sn_r3.book AS book,
  After_sn_r3.next AS next
FROM
  t_0_After_sn_r3 AS After_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.After_sn_t3

DROP TABLE IF EXISTS synalog_home.After_sn_t4;
CREATE TABLE synalog_home.After_sn_t4 ENGINE = Memory AS WITH t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_1_After_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      After_sn_t3.book AS book,
      Sequel.next AS next
    FROM
      synalog_home.After_sn_t3 AS After_sn_t3, t_2_Sequel AS Sequel
    WHERE
      (Sequel.book = After_sn_t3.next)
   UNION ALL
  
    SELECT
      t_2_Sequel.book AS book,
      t_2_Sequel.next AS next
    FROM
      t_2_Sequel
  
) AS UNUSED_TABLE_NAME  ),
t_0_After_sn_r4 AS (SELECT
  After_MultBodyAggAux_f6.book AS book,
  After_MultBodyAggAux_f6.next AS next
FROM
  t_1_After_MultBodyAggAux_f6 AS After_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  After_sn_r4.book AS book,
  After_sn_r4.next AS next
FROM
  t_0_After_sn_r4 AS After_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.After_sn_t4

DROP TABLE IF EXISTS synalog_home.After_sn_t5;
CREATE TABLE synalog_home.After_sn_t5 ENGINE = Memory AS WITH t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_1_After_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      After_sn_t4.book AS book,
      Sequel.next AS next
    FROM
      synalog_home.After_sn_t4 AS After_sn_t4, t_2_Sequel AS Sequel
    WHERE
      (Sequel.book = After_sn_t4.next)
   UNION ALL
  
    SELECT
      t_2_Sequel.book AS book,
      t_2_Sequel.next AS next
    FROM
      t_2_Sequel
  
) AS UNUSED_TABLE_NAME  ),
t_0_After_sn_r5 AS (SELECT
  After_MultBodyAggAux_f7.book AS book,
  After_MultBodyAggAux_f7.next AS next
FROM
  t_1_After_MultBodyAggAux_f7 AS After_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  After_sn_r5.book AS book,
  After_sn_r5.next AS next
FROM
  t_0_After_sn_r5 AS After_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.After_sn_t5

DROP TABLE IF EXISTS synalog_home.After_sn_full;
CREATE TABLE synalog_home.After_sn_full ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      After_sn_delta.book AS book,
      After_sn_delta.next AS next
    FROM
      synalog_home.After_sn_delta AS After_sn_delta
   UNION ALL
  
    SELECT
      After_sn_t1.book AS book,
      After_sn_t1.next AS next
    FROM
      synalog_home.After_sn_t1 AS After_sn_t1
   UNION ALL
  
    SELECT
      After_sn_t2.book AS book,
      After_sn_t2.next AS next
    FROM
      synalog_home.After_sn_t2 AS After_sn_t2
   UNION ALL
  
    SELECT
      After_sn_t3.book AS book,
      After_sn_t3.next AS next
    FROM
      synalog_home.After_sn_t3 AS After_sn_t3
   UNION ALL
  
    SELECT
      After_sn_t4.book AS book,
      After_sn_t4.next AS next
    FROM
      synalog_home.After_sn_t4 AS After_sn_t4
   UNION ALL
  
    SELECT
      After_sn_t5.book AS book,
      After_sn_t5.next AS next
    FROM
      synalog_home.After_sn_t5 AS After_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.After_sn_full

DROP TABLE IF EXISTS synalog_home.After_sn_new;
CREATE TABLE synalog_home.After_sn_new ENGINE = Memory AS WITH t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_1_After_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      After_sn_delta.book AS book,
      Sequel.next AS next
    FROM
      synalog_home.After_sn_delta AS After_sn_delta, t_2_Sequel AS Sequel
    WHERE
      (Sequel.book = After_sn_delta.next)
   UNION ALL
  
    SELECT
      t_2_Sequel.book AS book,
      t_2_Sequel.next AS next
    FROM
      t_2_Sequel
  
) AS UNUSED_TABLE_NAME  ),
t_0_After_sn_step AS (SELECT
  After_MultBodyAggAux_f8.book AS book,
  After_MultBodyAggAux_f8.next AS next
FROM
  t_1_After_MultBodyAggAux_f8 AS After_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  After_sn_step.book AS book,
  After_sn_step.next AS next
FROM
  t_0_After_sn_step AS After_sn_step
WHERE
  NOT ((if(toTypeName(After_sn_step.book) LIKE '%Float%' AND CAST(After_sn_step.book AS Nullable(String)) = '-0', '0', CAST(After_sn_step.book AS Nullable(String))), if(toTypeName(After_sn_step.next) LIKE '%Float%' AND CAST(After_sn_step.next AS Nullable(String)) = '-0', '0', CAST(After_sn_step.next AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    After_sn_full.book AS synalog_k0,
    After_sn_full.next AS synalog_k1
  FROM
    synalog_home.After_sn_full AS After_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.After_sn_full SELECT * FROM synalog_home.After_sn_new;

DROP TABLE IF EXISTS synalog_home.After_sn_delta;
CREATE TABLE synalog_home.After_sn_delta ENGINE = Memory AS WITH t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_1_After_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      After_sn_new.book AS book,
      Sequel.next AS next
    FROM
      synalog_home.After_sn_new AS After_sn_new, t_2_Sequel AS Sequel
    WHERE
      (Sequel.book = After_sn_new.next)
   UNION ALL
  
    SELECT
      t_2_Sequel.book AS book,
      t_2_Sequel.next AS next
    FROM
      t_2_Sequel
  
) AS UNUSED_TABLE_NAME  ),
t_0_After_sn_back_step AS (SELECT
  After_MultBodyAggAux_f1.book AS book,
  After_MultBodyAggAux_f1.next AS next
FROM
  t_1_After_MultBodyAggAux_f1 AS After_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  After_sn_back_step.book AS book,
  After_sn_back_step.next AS next
FROM
  t_0_After_sn_back_step AS After_sn_back_step
WHERE
  NOT ((if(toTypeName(After_sn_back_step.book) LIKE '%Float%' AND CAST(After_sn_back_step.book AS Nullable(String)) = '-0', '0', CAST(After_sn_back_step.book AS Nullable(String))), if(toTypeName(After_sn_back_step.next) LIKE '%Float%' AND CAST(After_sn_back_step.next AS Nullable(String)) = '-0', '0', CAST(After_sn_back_step.next AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    After_sn_full.book AS synalog_k0,
    After_sn_full.next AS synalog_k1
  FROM
    synalog_home.After_sn_full AS After_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.After_sn_full SELECT * FROM synalog_home.After_sn_delta;

DROP TABLE IF EXISTS synalog_home.After_sn_new;
CREATE TABLE synalog_home.After_sn_new ENGINE = Memory AS WITH t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_1_After_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      After_sn_delta.book AS book,
      Sequel.next AS next
    FROM
      synalog_home.After_sn_delta AS After_sn_delta, t_2_Sequel AS Sequel
    WHERE
      (Sequel.book = After_sn_delta.next)
   UNION ALL
  
    SELECT
      t_2_Sequel.book AS book,
      t_2_Sequel.next AS next
    FROM
      t_2_Sequel
  
) AS UNUSED_TABLE_NAME  ),
t_0_After_sn_step AS (SELECT
  After_MultBodyAggAux_f8.book AS book,
  After_MultBodyAggAux_f8.next AS next
FROM
  t_1_After_MultBodyAggAux_f8 AS After_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  After_sn_step.book AS book,
  After_sn_step.next AS next
FROM
  t_0_After_sn_step AS After_sn_step
WHERE
  NOT ((if(toTypeName(After_sn_step.book) LIKE '%Float%' AND CAST(After_sn_step.book AS Nullable(String)) = '-0', '0', CAST(After_sn_step.book AS Nullable(String))), if(toTypeName(After_sn_step.next) LIKE '%Float%' AND CAST(After_sn_step.next AS Nullable(String)) = '-0', '0', CAST(After_sn_step.next AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    After_sn_full.book AS synalog_k0,
    After_sn_full.next AS synalog_k1
  FROM
    synalog_home.After_sn_full AS After_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.After_sn_full SELECT * FROM synalog_home.After_sn_new;

DROP TABLE IF EXISTS synalog_home.After_sn_delta;
CREATE TABLE synalog_home.After_sn_delta ENGINE = Memory AS WITH t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_1_After_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      After_sn_new.book AS book,
      Sequel.next AS next
    FROM
      synalog_home.After_sn_new AS After_sn_new, t_2_Sequel AS Sequel
    WHERE
      (Sequel.book = After_sn_new.next)
   UNION ALL
  
    SELECT
      t_2_Sequel.book AS book,
      t_2_Sequel.next AS next
    FROM
      t_2_Sequel
  
) AS UNUSED_TABLE_NAME  ),
t_0_After_sn_back_step AS (SELECT
  After_MultBodyAggAux_f1.book AS book,
  After_MultBodyAggAux_f1.next AS next
FROM
  t_1_After_MultBodyAggAux_f1 AS After_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  After_sn_back_step.book AS book,
  After_sn_back_step.next AS next
FROM
  t_0_After_sn_back_step AS After_sn_back_step
WHERE
  NOT ((if(toTypeName(After_sn_back_step.book) LIKE '%Float%' AND CAST(After_sn_back_step.book AS Nullable(String)) = '-0', '0', CAST(After_sn_back_step.book AS Nullable(String))), if(toTypeName(After_sn_back_step.next) LIKE '%Float%' AND CAST(After_sn_back_step.next AS Nullable(String)) = '-0', '0', CAST(After_sn_back_step.next AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    After_sn_full.book AS synalog_k0,
    After_sn_full.next AS synalog_k1
  FROM
    synalog_home.After_sn_full AS After_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.After_sn_full SELECT * FROM synalog_home.After_sn_delta;

DROP TABLE IF EXISTS synalog_home.After_sn_new;
CREATE TABLE synalog_home.After_sn_new ENGINE = Memory AS WITH t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_1_After_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      After_sn_delta.book AS book,
      Sequel.next AS next
    FROM
      synalog_home.After_sn_delta AS After_sn_delta, t_2_Sequel AS Sequel
    WHERE
      (Sequel.book = After_sn_delta.next)
   UNION ALL
  
    SELECT
      t_2_Sequel.book AS book,
      t_2_Sequel.next AS next
    FROM
      t_2_Sequel
  
) AS UNUSED_TABLE_NAME  ),
t_0_After_sn_step AS (SELECT
  After_MultBodyAggAux_f8.book AS book,
  After_MultBodyAggAux_f8.next AS next
FROM
  t_1_After_MultBodyAggAux_f8 AS After_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  After_sn_step.book AS book,
  After_sn_step.next AS next
FROM
  t_0_After_sn_step AS After_sn_step
WHERE
  NOT ((if(toTypeName(After_sn_step.book) LIKE '%Float%' AND CAST(After_sn_step.book AS Nullable(String)) = '-0', '0', CAST(After_sn_step.book AS Nullable(String))), if(toTypeName(After_sn_step.next) LIKE '%Float%' AND CAST(After_sn_step.next AS Nullable(String)) = '-0', '0', CAST(After_sn_step.next AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    After_sn_full.book AS synalog_k0,
    After_sn_full.next AS synalog_k1
  FROM
    synalog_home.After_sn_full AS After_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.After_sn_full SELECT * FROM synalog_home.After_sn_new;

DROP TABLE IF EXISTS synalog_home.After_sn_delta;
CREATE TABLE synalog_home.After_sn_delta ENGINE = Memory AS WITH t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_1_After_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      After_sn_new.book AS book,
      Sequel.next AS next
    FROM
      synalog_home.After_sn_new AS After_sn_new, t_2_Sequel AS Sequel
    WHERE
      (Sequel.book = After_sn_new.next)
   UNION ALL
  
    SELECT
      t_2_Sequel.book AS book,
      t_2_Sequel.next AS next
    FROM
      t_2_Sequel
  
) AS UNUSED_TABLE_NAME  ),
t_0_After_sn_back_step AS (SELECT
  After_MultBodyAggAux_f1.book AS book,
  After_MultBodyAggAux_f1.next AS next
FROM
  t_1_After_MultBodyAggAux_f1 AS After_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  After_sn_back_step.book AS book,
  After_sn_back_step.next AS next
FROM
  t_0_After_sn_back_step AS After_sn_back_step
WHERE
  NOT ((if(toTypeName(After_sn_back_step.book) LIKE '%Float%' AND CAST(After_sn_back_step.book AS Nullable(String)) = '-0', '0', CAST(After_sn_back_step.book AS Nullable(String))), if(toTypeName(After_sn_back_step.next) LIKE '%Float%' AND CAST(After_sn_back_step.next AS Nullable(String)) = '-0', '0', CAST(After_sn_back_step.next AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    After_sn_full.book AS synalog_k0,
    After_sn_full.next AS synalog_k1
  FROM
    synalog_home.After_sn_full AS After_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.After_sn_full SELECT * FROM synalog_home.After_sn_delta;

WITH t_2_Sequel AS (SELECT * FROM (
  
    SELECT
      2 AS book,
      3 AS next
   UNION ALL
  
    SELECT
      4 AS book,
      5 AS next
   UNION ALL
  
    SELECT
      8 AS book,
      9 AS next
   UNION ALL
  
    SELECT
      1 AS book,
      2 AS next
  
) AS UNUSED_TABLE_NAME  ),
t_1_IsSequel AS (SELECT
  Sequel.next AS book
FROM
  t_2_Sequel AS Sequel
GROUP BY 1),
t_0_C AS (SELECT
  After_sn_full.book AS book,
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.After_sn_full AS After_sn_full
WHERE
  NOT (After_sn_full.book IS NOT NULL AND if(toTypeName(After_sn_full.book) LIKE '%Float%' AND CAST(After_sn_full.book AS Nullable(String)) = '-0', '0', CAST(After_sn_full.book AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    IsSequel.book AS synalog_k0
  FROM
    t_1_IsSequel AS IsSequel
  GROUP BY 1) AS synalog_m))
GROUP BY 1)
SELECT
  C.book AS book,
  ((((C.n) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((C.n) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((C.n) + (1)) * toInt8(1)) - ((toFloat64(C.n)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  t_0_C AS C ORDER BY book, n;