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

DROP TABLE IF EXISTS synalog_home.Under_sn_delta;
CREATE TABLE synalog_home.Under_sn_delta ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      t_1_Manages.boss AS boss,
      t_1_Manages.report AS report
    FROM
      t_2_Manages AS t_1_Manages
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Under_MultBodyAggAux_f2.boss AS boss,
  Under_MultBodyAggAux_f2.report AS report
FROM
  t_0_Under_MultBodyAggAux_f2 AS Under_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.Under_sn_delta

DROP TABLE IF EXISTS synalog_home.Under_sn_t0;
CREATE TABLE synalog_home.Under_sn_t0 ENGINE = Memory AS SELECT
  Under_sn_delta.boss AS boss,
  Under_sn_delta.report AS report
FROM
  synalog_home.Under_sn_delta AS Under_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Under_sn_t0

DROP TABLE IF EXISTS synalog_home.Under_sn_t1;
CREATE TABLE synalog_home.Under_sn_t1 ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_1_Under_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      Under_sn_t0.boss AS boss,
      Manages.report AS report
    FROM
      synalog_home.Under_sn_t0 AS Under_sn_t0, t_2_Manages AS Manages
    WHERE
      (Manages.boss = Under_sn_t0.report)
   UNION ALL
  
    SELECT
      t_2_Manages.boss AS boss,
      t_2_Manages.report AS report
    FROM
      t_2_Manages
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_sn_r1 AS (SELECT
  Under_MultBodyAggAux_f3.boss AS boss,
  Under_MultBodyAggAux_f3.report AS report
FROM
  t_1_Under_MultBodyAggAux_f3 AS Under_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  Under_sn_r1.boss AS boss,
  Under_sn_r1.report AS report
FROM
  t_0_Under_sn_r1 AS Under_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Under_sn_t1

DROP TABLE IF EXISTS synalog_home.Under_sn_t2;
CREATE TABLE synalog_home.Under_sn_t2 ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_1_Under_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      Under_sn_t1.boss AS boss,
      Manages.report AS report
    FROM
      synalog_home.Under_sn_t1 AS Under_sn_t1, t_2_Manages AS Manages
    WHERE
      (Manages.boss = Under_sn_t1.report)
   UNION ALL
  
    SELECT
      t_2_Manages.boss AS boss,
      t_2_Manages.report AS report
    FROM
      t_2_Manages
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_sn_r2 AS (SELECT
  Under_MultBodyAggAux_f4.boss AS boss,
  Under_MultBodyAggAux_f4.report AS report
FROM
  t_1_Under_MultBodyAggAux_f4 AS Under_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  Under_sn_r2.boss AS boss,
  Under_sn_r2.report AS report
FROM
  t_0_Under_sn_r2 AS Under_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Under_sn_t2

DROP TABLE IF EXISTS synalog_home.Under_sn_t3;
CREATE TABLE synalog_home.Under_sn_t3 ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_1_Under_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      Under_sn_t2.boss AS boss,
      Manages.report AS report
    FROM
      synalog_home.Under_sn_t2 AS Under_sn_t2, t_2_Manages AS Manages
    WHERE
      (Manages.boss = Under_sn_t2.report)
   UNION ALL
  
    SELECT
      t_2_Manages.boss AS boss,
      t_2_Manages.report AS report
    FROM
      t_2_Manages
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_sn_r3 AS (SELECT
  Under_MultBodyAggAux_f5.boss AS boss,
  Under_MultBodyAggAux_f5.report AS report
FROM
  t_1_Under_MultBodyAggAux_f5 AS Under_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  Under_sn_r3.boss AS boss,
  Under_sn_r3.report AS report
FROM
  t_0_Under_sn_r3 AS Under_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Under_sn_t3

DROP TABLE IF EXISTS synalog_home.Under_sn_t4;
CREATE TABLE synalog_home.Under_sn_t4 ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_1_Under_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      Under_sn_t3.boss AS boss,
      Manages.report AS report
    FROM
      synalog_home.Under_sn_t3 AS Under_sn_t3, t_2_Manages AS Manages
    WHERE
      (Manages.boss = Under_sn_t3.report)
   UNION ALL
  
    SELECT
      t_2_Manages.boss AS boss,
      t_2_Manages.report AS report
    FROM
      t_2_Manages
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_sn_r4 AS (SELECT
  Under_MultBodyAggAux_f6.boss AS boss,
  Under_MultBodyAggAux_f6.report AS report
FROM
  t_1_Under_MultBodyAggAux_f6 AS Under_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  Under_sn_r4.boss AS boss,
  Under_sn_r4.report AS report
FROM
  t_0_Under_sn_r4 AS Under_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Under_sn_t4

DROP TABLE IF EXISTS synalog_home.Under_sn_t5;
CREATE TABLE synalog_home.Under_sn_t5 ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_1_Under_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      Under_sn_t4.boss AS boss,
      Manages.report AS report
    FROM
      synalog_home.Under_sn_t4 AS Under_sn_t4, t_2_Manages AS Manages
    WHERE
      (Manages.boss = Under_sn_t4.report)
   UNION ALL
  
    SELECT
      t_2_Manages.boss AS boss,
      t_2_Manages.report AS report
    FROM
      t_2_Manages
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_sn_r5 AS (SELECT
  Under_MultBodyAggAux_f7.boss AS boss,
  Under_MultBodyAggAux_f7.report AS report
FROM
  t_1_Under_MultBodyAggAux_f7 AS Under_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  Under_sn_r5.boss AS boss,
  Under_sn_r5.report AS report
FROM
  t_0_Under_sn_r5 AS Under_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Under_sn_t5

DROP TABLE IF EXISTS synalog_home.Under_sn_full;
CREATE TABLE synalog_home.Under_sn_full ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      Under_sn_delta.boss AS boss,
      Under_sn_delta.report AS report
    FROM
      synalog_home.Under_sn_delta AS Under_sn_delta
   UNION ALL
  
    SELECT
      Under_sn_t1.boss AS boss,
      Under_sn_t1.report AS report
    FROM
      synalog_home.Under_sn_t1 AS Under_sn_t1
   UNION ALL
  
    SELECT
      Under_sn_t2.boss AS boss,
      Under_sn_t2.report AS report
    FROM
      synalog_home.Under_sn_t2 AS Under_sn_t2
   UNION ALL
  
    SELECT
      Under_sn_t3.boss AS boss,
      Under_sn_t3.report AS report
    FROM
      synalog_home.Under_sn_t3 AS Under_sn_t3
   UNION ALL
  
    SELECT
      Under_sn_t4.boss AS boss,
      Under_sn_t4.report AS report
    FROM
      synalog_home.Under_sn_t4 AS Under_sn_t4
   UNION ALL
  
    SELECT
      Under_sn_t5.boss AS boss,
      Under_sn_t5.report AS report
    FROM
      synalog_home.Under_sn_t5 AS Under_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.Under_sn_full

DROP TABLE IF EXISTS synalog_home.Under_sn_new;
CREATE TABLE synalog_home.Under_sn_new ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_1_Under_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Under_sn_delta.boss AS boss,
      Manages.report AS report
    FROM
      synalog_home.Under_sn_delta AS Under_sn_delta, t_2_Manages AS Manages
    WHERE
      (Manages.boss = Under_sn_delta.report)
   UNION ALL
  
    SELECT
      t_2_Manages.boss AS boss,
      t_2_Manages.report AS report
    FROM
      t_2_Manages
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_sn_step AS (SELECT
  Under_MultBodyAggAux_f8.boss AS boss,
  Under_MultBodyAggAux_f8.report AS report
FROM
  t_1_Under_MultBodyAggAux_f8 AS Under_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Under_sn_step.boss AS boss,
  Under_sn_step.report AS report
FROM
  t_0_Under_sn_step AS Under_sn_step
WHERE
  NOT ((if(toTypeName(Under_sn_step.boss) LIKE '%Float%' AND CAST(Under_sn_step.boss AS Nullable(String)) = '-0', '0', CAST(Under_sn_step.boss AS Nullable(String))), if(toTypeName(Under_sn_step.report) LIKE '%Float%' AND CAST(Under_sn_step.report AS Nullable(String)) = '-0', '0', CAST(Under_sn_step.report AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Under_sn_full.boss AS synalog_k0,
    Under_sn_full.report AS synalog_k1
  FROM
    synalog_home.Under_sn_full AS Under_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Under_sn_full SELECT * FROM synalog_home.Under_sn_new;

DROP TABLE IF EXISTS synalog_home.Under_sn_delta;
CREATE TABLE synalog_home.Under_sn_delta ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_1_Under_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Under_sn_new.boss AS boss,
      Manages.report AS report
    FROM
      synalog_home.Under_sn_new AS Under_sn_new, t_2_Manages AS Manages
    WHERE
      (Manages.boss = Under_sn_new.report)
   UNION ALL
  
    SELECT
      t_2_Manages.boss AS boss,
      t_2_Manages.report AS report
    FROM
      t_2_Manages
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_sn_back_step AS (SELECT
  Under_MultBodyAggAux_f1.boss AS boss,
  Under_MultBodyAggAux_f1.report AS report
FROM
  t_1_Under_MultBodyAggAux_f1 AS Under_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Under_sn_back_step.boss AS boss,
  Under_sn_back_step.report AS report
FROM
  t_0_Under_sn_back_step AS Under_sn_back_step
WHERE
  NOT ((if(toTypeName(Under_sn_back_step.boss) LIKE '%Float%' AND CAST(Under_sn_back_step.boss AS Nullable(String)) = '-0', '0', CAST(Under_sn_back_step.boss AS Nullable(String))), if(toTypeName(Under_sn_back_step.report) LIKE '%Float%' AND CAST(Under_sn_back_step.report AS Nullable(String)) = '-0', '0', CAST(Under_sn_back_step.report AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Under_sn_full.boss AS synalog_k0,
    Under_sn_full.report AS synalog_k1
  FROM
    synalog_home.Under_sn_full AS Under_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Under_sn_full SELECT * FROM synalog_home.Under_sn_delta;

DROP TABLE IF EXISTS synalog_home.Under_sn_new;
CREATE TABLE synalog_home.Under_sn_new ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_1_Under_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Under_sn_delta.boss AS boss,
      Manages.report AS report
    FROM
      synalog_home.Under_sn_delta AS Under_sn_delta, t_2_Manages AS Manages
    WHERE
      (Manages.boss = Under_sn_delta.report)
   UNION ALL
  
    SELECT
      t_2_Manages.boss AS boss,
      t_2_Manages.report AS report
    FROM
      t_2_Manages
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_sn_step AS (SELECT
  Under_MultBodyAggAux_f8.boss AS boss,
  Under_MultBodyAggAux_f8.report AS report
FROM
  t_1_Under_MultBodyAggAux_f8 AS Under_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Under_sn_step.boss AS boss,
  Under_sn_step.report AS report
FROM
  t_0_Under_sn_step AS Under_sn_step
WHERE
  NOT ((if(toTypeName(Under_sn_step.boss) LIKE '%Float%' AND CAST(Under_sn_step.boss AS Nullable(String)) = '-0', '0', CAST(Under_sn_step.boss AS Nullable(String))), if(toTypeName(Under_sn_step.report) LIKE '%Float%' AND CAST(Under_sn_step.report AS Nullable(String)) = '-0', '0', CAST(Under_sn_step.report AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Under_sn_full.boss AS synalog_k0,
    Under_sn_full.report AS synalog_k1
  FROM
    synalog_home.Under_sn_full AS Under_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Under_sn_full SELECT * FROM synalog_home.Under_sn_new;

DROP TABLE IF EXISTS synalog_home.Under_sn_delta;
CREATE TABLE synalog_home.Under_sn_delta ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_1_Under_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Under_sn_new.boss AS boss,
      Manages.report AS report
    FROM
      synalog_home.Under_sn_new AS Under_sn_new, t_2_Manages AS Manages
    WHERE
      (Manages.boss = Under_sn_new.report)
   UNION ALL
  
    SELECT
      t_2_Manages.boss AS boss,
      t_2_Manages.report AS report
    FROM
      t_2_Manages
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_sn_back_step AS (SELECT
  Under_MultBodyAggAux_f1.boss AS boss,
  Under_MultBodyAggAux_f1.report AS report
FROM
  t_1_Under_MultBodyAggAux_f1 AS Under_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Under_sn_back_step.boss AS boss,
  Under_sn_back_step.report AS report
FROM
  t_0_Under_sn_back_step AS Under_sn_back_step
WHERE
  NOT ((if(toTypeName(Under_sn_back_step.boss) LIKE '%Float%' AND CAST(Under_sn_back_step.boss AS Nullable(String)) = '-0', '0', CAST(Under_sn_back_step.boss AS Nullable(String))), if(toTypeName(Under_sn_back_step.report) LIKE '%Float%' AND CAST(Under_sn_back_step.report AS Nullable(String)) = '-0', '0', CAST(Under_sn_back_step.report AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Under_sn_full.boss AS synalog_k0,
    Under_sn_full.report AS synalog_k1
  FROM
    synalog_home.Under_sn_full AS Under_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Under_sn_full SELECT * FROM synalog_home.Under_sn_delta;

DROP TABLE IF EXISTS synalog_home.Under_sn_new;
CREATE TABLE synalog_home.Under_sn_new ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_1_Under_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Under_sn_delta.boss AS boss,
      Manages.report AS report
    FROM
      synalog_home.Under_sn_delta AS Under_sn_delta, t_2_Manages AS Manages
    WHERE
      (Manages.boss = Under_sn_delta.report)
   UNION ALL
  
    SELECT
      t_2_Manages.boss AS boss,
      t_2_Manages.report AS report
    FROM
      t_2_Manages
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_sn_step AS (SELECT
  Under_MultBodyAggAux_f8.boss AS boss,
  Under_MultBodyAggAux_f8.report AS report
FROM
  t_1_Under_MultBodyAggAux_f8 AS Under_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Under_sn_step.boss AS boss,
  Under_sn_step.report AS report
FROM
  t_0_Under_sn_step AS Under_sn_step
WHERE
  NOT ((if(toTypeName(Under_sn_step.boss) LIKE '%Float%' AND CAST(Under_sn_step.boss AS Nullable(String)) = '-0', '0', CAST(Under_sn_step.boss AS Nullable(String))), if(toTypeName(Under_sn_step.report) LIKE '%Float%' AND CAST(Under_sn_step.report AS Nullable(String)) = '-0', '0', CAST(Under_sn_step.report AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Under_sn_full.boss AS synalog_k0,
    Under_sn_full.report AS synalog_k1
  FROM
    synalog_home.Under_sn_full AS Under_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Under_sn_full SELECT * FROM synalog_home.Under_sn_new;

DROP TABLE IF EXISTS synalog_home.Under_sn_delta;
CREATE TABLE synalog_home.Under_sn_delta ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_1_Under_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Under_sn_new.boss AS boss,
      Manages.report AS report
    FROM
      synalog_home.Under_sn_new AS Under_sn_new, t_2_Manages AS Manages
    WHERE
      (Manages.boss = Under_sn_new.report)
   UNION ALL
  
    SELECT
      t_2_Manages.boss AS boss,
      t_2_Manages.report AS report
    FROM
      t_2_Manages
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_sn_back_step AS (SELECT
  Under_MultBodyAggAux_f1.boss AS boss,
  Under_MultBodyAggAux_f1.report AS report
FROM
  t_1_Under_MultBodyAggAux_f1 AS Under_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Under_sn_back_step.boss AS boss,
  Under_sn_back_step.report AS report
FROM
  t_0_Under_sn_back_step AS Under_sn_back_step
WHERE
  NOT ((if(toTypeName(Under_sn_back_step.boss) LIKE '%Float%' AND CAST(Under_sn_back_step.boss AS Nullable(String)) = '-0', '0', CAST(Under_sn_back_step.boss AS Nullable(String))), if(toTypeName(Under_sn_back_step.report) LIKE '%Float%' AND CAST(Under_sn_back_step.report AS Nullable(String)) = '-0', '0', CAST(Under_sn_back_step.report AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Under_sn_full.boss AS synalog_k0,
    Under_sn_full.report AS synalog_k1
  FROM
    synalog_home.Under_sn_full AS Under_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Under_sn_full SELECT * FROM synalog_home.Under_sn_delta;

DROP TABLE IF EXISTS synalog_home.Under_sn_new;
CREATE TABLE synalog_home.Under_sn_new ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_1_Under_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Under_sn_delta.boss AS boss,
      Manages.report AS report
    FROM
      synalog_home.Under_sn_delta AS Under_sn_delta, t_2_Manages AS Manages
    WHERE
      (Manages.boss = Under_sn_delta.report)
   UNION ALL
  
    SELECT
      t_2_Manages.boss AS boss,
      t_2_Manages.report AS report
    FROM
      t_2_Manages
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_sn_step AS (SELECT
  Under_MultBodyAggAux_f8.boss AS boss,
  Under_MultBodyAggAux_f8.report AS report
FROM
  t_1_Under_MultBodyAggAux_f8 AS Under_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  Under_sn_step.boss AS boss,
  Under_sn_step.report AS report
FROM
  t_0_Under_sn_step AS Under_sn_step
WHERE
  NOT ((if(toTypeName(Under_sn_step.boss) LIKE '%Float%' AND CAST(Under_sn_step.boss AS Nullable(String)) = '-0', '0', CAST(Under_sn_step.boss AS Nullable(String))), if(toTypeName(Under_sn_step.report) LIKE '%Float%' AND CAST(Under_sn_step.report AS Nullable(String)) = '-0', '0', CAST(Under_sn_step.report AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Under_sn_full.boss AS synalog_k0,
    Under_sn_full.report AS synalog_k1
  FROM
    synalog_home.Under_sn_full AS Under_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Under_sn_full SELECT * FROM synalog_home.Under_sn_new;

DROP TABLE IF EXISTS synalog_home.Under_sn_delta;
CREATE TABLE synalog_home.Under_sn_delta ENGINE = Memory AS WITH t_2_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_1_Under_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Under_sn_new.boss AS boss,
      Manages.report AS report
    FROM
      synalog_home.Under_sn_new AS Under_sn_new, t_2_Manages AS Manages
    WHERE
      (Manages.boss = Under_sn_new.report)
   UNION ALL
  
    SELECT
      t_2_Manages.boss AS boss,
      t_2_Manages.report AS report
    FROM
      t_2_Manages
  
) AS UNUSED_TABLE_NAME  ),
t_0_Under_sn_back_step AS (SELECT
  Under_MultBodyAggAux_f1.boss AS boss,
  Under_MultBodyAggAux_f1.report AS report
FROM
  t_1_Under_MultBodyAggAux_f1 AS Under_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  Under_sn_back_step.boss AS boss,
  Under_sn_back_step.report AS report
FROM
  t_0_Under_sn_back_step AS Under_sn_back_step
WHERE
  NOT ((if(toTypeName(Under_sn_back_step.boss) LIKE '%Float%' AND CAST(Under_sn_back_step.boss AS Nullable(String)) = '-0', '0', CAST(Under_sn_back_step.boss AS Nullable(String))), if(toTypeName(Under_sn_back_step.report) LIKE '%Float%' AND CAST(Under_sn_back_step.report AS Nullable(String)) = '-0', '0', CAST(Under_sn_back_step.report AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Under_sn_full.boss AS synalog_k0,
    Under_sn_full.report AS synalog_k1
  FROM
    synalog_home.Under_sn_full AS Under_sn_full
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Under_sn_full SELECT * FROM synalog_home.Under_sn_delta;

DROP TABLE IF EXISTS synalog_home.Under;
CREATE TABLE synalog_home.Under ENGINE = Memory AS SELECT
  Under_sn_full.boss AS boss,
  Under_sn_full.report AS report
FROM
  synalog_home.Under_sn_full AS Under_sn_full;

-- Interacting with table synalog_home.Under

SELECT
  Under.report AS report
FROM
  synalog_home.Under AS Under
WHERE
  NOT (Under.report IS NOT NULL AND if(toTypeName(Under.report) LIKE '%Float%' AND CAST(Under.report AS Nullable(String)) = '-0', '0', CAST(Under.report AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    t_0_Under.report AS synalog_k0
  FROM
    synalog_home.Under AS t_0_Under
  WHERE
    (t_0_Under.boss = 'cto')
  GROUP BY 1) AS synalog_m)) AND
  (Under.boss = 'ceo') ORDER BY report;