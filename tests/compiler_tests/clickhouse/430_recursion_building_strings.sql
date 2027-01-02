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

DROP TABLE IF EXISTS synalog_home.W_sn_delta;
CREATE TABLE synalog_home.W_sn_delta ENGINE = Memory AS WITH t_0_W_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      'a' AS w
  
) AS UNUSED_TABLE_NAME  )
SELECT
  W_MultBodyAggAux_f2.w AS w
FROM
  t_0_W_MultBodyAggAux_f2 AS W_MultBodyAggAux_f2
GROUP BY 1;

-- Interacting with table synalog_home.W_sn_delta

DROP TABLE IF EXISTS synalog_home.W_sn_t0;
CREATE TABLE synalog_home.W_sn_t0 ENGINE = Memory AS SELECT
  W_sn_delta.w AS w
FROM
  synalog_home.W_sn_delta AS W_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.W_sn_t0

DROP TABLE IF EXISTS synalog_home.W_sn_t1;
CREATE TABLE synalog_home.W_sn_t1 ENGINE = Memory AS WITH t_1_W_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      (concat(W_sn_t0.w, 'a')) AS w
    FROM
      synalog_home.W_sn_t0 AS W_sn_t0
    WHERE
      (toInt64(lengthUTF8(W_sn_t0.w)) < 3)
   UNION ALL
  
    SELECT
      'a' AS w
  
) AS UNUSED_TABLE_NAME  ),
t_0_W_sn_r1 AS (SELECT
  W_MultBodyAggAux_f3.w AS w
FROM
  t_1_W_MultBodyAggAux_f3 AS W_MultBodyAggAux_f3
GROUP BY 1)
SELECT
  W_sn_r1.w AS w
FROM
  t_0_W_sn_r1 AS W_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.W_sn_t1

DROP TABLE IF EXISTS synalog_home.W_sn_t2;
CREATE TABLE synalog_home.W_sn_t2 ENGINE = Memory AS WITH t_1_W_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      (concat(W_sn_t1.w, 'a')) AS w
    FROM
      synalog_home.W_sn_t1 AS W_sn_t1
    WHERE
      (toInt64(lengthUTF8(W_sn_t1.w)) < 3)
   UNION ALL
  
    SELECT
      'a' AS w
  
) AS UNUSED_TABLE_NAME  ),
t_0_W_sn_r2 AS (SELECT
  W_MultBodyAggAux_f4.w AS w
FROM
  t_1_W_MultBodyAggAux_f4 AS W_MultBodyAggAux_f4
GROUP BY 1)
SELECT
  W_sn_r2.w AS w
FROM
  t_0_W_sn_r2 AS W_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.W_sn_t2

DROP TABLE IF EXISTS synalog_home.W_sn_t3;
CREATE TABLE synalog_home.W_sn_t3 ENGINE = Memory AS WITH t_1_W_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      (concat(W_sn_t2.w, 'a')) AS w
    FROM
      synalog_home.W_sn_t2 AS W_sn_t2
    WHERE
      (toInt64(lengthUTF8(W_sn_t2.w)) < 3)
   UNION ALL
  
    SELECT
      'a' AS w
  
) AS UNUSED_TABLE_NAME  ),
t_0_W_sn_r3 AS (SELECT
  W_MultBodyAggAux_f5.w AS w
FROM
  t_1_W_MultBodyAggAux_f5 AS W_MultBodyAggAux_f5
GROUP BY 1)
SELECT
  W_sn_r3.w AS w
FROM
  t_0_W_sn_r3 AS W_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.W_sn_t3

DROP TABLE IF EXISTS synalog_home.W_sn_full;
CREATE TABLE synalog_home.W_sn_full ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      W_sn_delta.w AS w
    FROM
      synalog_home.W_sn_delta AS W_sn_delta
   UNION ALL
  
    SELECT
      W_sn_t1.w AS w
    FROM
      synalog_home.W_sn_t1 AS W_sn_t1
   UNION ALL
  
    SELECT
      W_sn_t2.w AS w
    FROM
      synalog_home.W_sn_t2 AS W_sn_t2
   UNION ALL
  
    SELECT
      W_sn_t3.w AS w
    FROM
      synalog_home.W_sn_t3 AS W_sn_t3
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.W_sn_full

DROP TABLE IF EXISTS synalog_home.W_sn_new;
CREATE TABLE synalog_home.W_sn_new ENGINE = Memory AS WITH t_1_W_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      (concat(W_sn_delta.w, 'a')) AS w
    FROM
      synalog_home.W_sn_delta AS W_sn_delta
    WHERE
      (toInt64(lengthUTF8(W_sn_delta.w)) < 3)
   UNION ALL
  
    SELECT
      'a' AS w
  
) AS UNUSED_TABLE_NAME  ),
t_0_W_sn_step AS (SELECT
  W_MultBodyAggAux_f6.w AS w
FROM
  t_1_W_MultBodyAggAux_f6 AS W_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  W_sn_step.w AS w
FROM
  t_0_W_sn_step AS W_sn_step
WHERE
  NOT (if(toTypeName(W_sn_step.w) LIKE '%Float%' AND CAST(W_sn_step.w AS Nullable(String)) = '-0', '0', CAST(W_sn_step.w AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    W_sn_full.w AS synalog_k0
  FROM
    synalog_home.W_sn_full AS W_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.W_sn_full SELECT * FROM synalog_home.W_sn_new;

DROP TABLE IF EXISTS synalog_home.W_sn_delta;
CREATE TABLE synalog_home.W_sn_delta ENGINE = Memory AS WITH t_1_W_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (concat(W_sn_new.w, 'a')) AS w
    FROM
      synalog_home.W_sn_new AS W_sn_new
    WHERE
      (toInt64(lengthUTF8(W_sn_new.w)) < 3)
   UNION ALL
  
    SELECT
      'a' AS w
  
) AS UNUSED_TABLE_NAME  ),
t_0_W_sn_back_step AS (SELECT
  W_MultBodyAggAux_f1.w AS w
FROM
  t_1_W_MultBodyAggAux_f1 AS W_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  W_sn_back_step.w AS w
FROM
  t_0_W_sn_back_step AS W_sn_back_step
WHERE
  NOT (if(toTypeName(W_sn_back_step.w) LIKE '%Float%' AND CAST(W_sn_back_step.w AS Nullable(String)) = '-0', '0', CAST(W_sn_back_step.w AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    W_sn_full.w AS synalog_k0
  FROM
    synalog_home.W_sn_full AS W_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.W_sn_full SELECT * FROM synalog_home.W_sn_delta;

DROP TABLE IF EXISTS synalog_home.W_sn_new;
CREATE TABLE synalog_home.W_sn_new ENGINE = Memory AS WITH t_1_W_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      (concat(W_sn_delta.w, 'a')) AS w
    FROM
      synalog_home.W_sn_delta AS W_sn_delta
    WHERE
      (toInt64(lengthUTF8(W_sn_delta.w)) < 3)
   UNION ALL
  
    SELECT
      'a' AS w
  
) AS UNUSED_TABLE_NAME  ),
t_0_W_sn_step AS (SELECT
  W_MultBodyAggAux_f6.w AS w
FROM
  t_1_W_MultBodyAggAux_f6 AS W_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  W_sn_step.w AS w
FROM
  t_0_W_sn_step AS W_sn_step
WHERE
  NOT (if(toTypeName(W_sn_step.w) LIKE '%Float%' AND CAST(W_sn_step.w AS Nullable(String)) = '-0', '0', CAST(W_sn_step.w AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    W_sn_full.w AS synalog_k0
  FROM
    synalog_home.W_sn_full AS W_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.W_sn_full SELECT * FROM synalog_home.W_sn_new;

DROP TABLE IF EXISTS synalog_home.W_sn_delta;
CREATE TABLE synalog_home.W_sn_delta ENGINE = Memory AS WITH t_1_W_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (concat(W_sn_new.w, 'a')) AS w
    FROM
      synalog_home.W_sn_new AS W_sn_new
    WHERE
      (toInt64(lengthUTF8(W_sn_new.w)) < 3)
   UNION ALL
  
    SELECT
      'a' AS w
  
) AS UNUSED_TABLE_NAME  ),
t_0_W_sn_back_step AS (SELECT
  W_MultBodyAggAux_f1.w AS w
FROM
  t_1_W_MultBodyAggAux_f1 AS W_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  W_sn_back_step.w AS w
FROM
  t_0_W_sn_back_step AS W_sn_back_step
WHERE
  NOT (if(toTypeName(W_sn_back_step.w) LIKE '%Float%' AND CAST(W_sn_back_step.w AS Nullable(String)) = '-0', '0', CAST(W_sn_back_step.w AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    W_sn_full.w AS synalog_k0
  FROM
    synalog_home.W_sn_full AS W_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.W_sn_full SELECT * FROM synalog_home.W_sn_delta;

DROP TABLE IF EXISTS synalog_home.W_sn_new;
CREATE TABLE synalog_home.W_sn_new ENGINE = Memory AS WITH t_1_W_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      (concat(W_sn_delta.w, 'a')) AS w
    FROM
      synalog_home.W_sn_delta AS W_sn_delta
    WHERE
      (toInt64(lengthUTF8(W_sn_delta.w)) < 3)
   UNION ALL
  
    SELECT
      'a' AS w
  
) AS UNUSED_TABLE_NAME  ),
t_0_W_sn_step AS (SELECT
  W_MultBodyAggAux_f6.w AS w
FROM
  t_1_W_MultBodyAggAux_f6 AS W_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  W_sn_step.w AS w
FROM
  t_0_W_sn_step AS W_sn_step
WHERE
  NOT (if(toTypeName(W_sn_step.w) LIKE '%Float%' AND CAST(W_sn_step.w AS Nullable(String)) = '-0', '0', CAST(W_sn_step.w AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    W_sn_full.w AS synalog_k0
  FROM
    synalog_home.W_sn_full AS W_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.W_sn_full SELECT * FROM synalog_home.W_sn_new;

SELECT
  W_sn_full.w AS w
FROM
  synalog_home.W_sn_full AS W_sn_full ORDER BY w;