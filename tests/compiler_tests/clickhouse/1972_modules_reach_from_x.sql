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

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_delta_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_delta_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_MultBodyAggAux_f2_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Graph_Reach_MultBodyAggAux_f2_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f2_f9.b AS b
FROM
  t_0_Graph_Reach_MultBodyAggAux_f2_f9 AS Graph_Reach_MultBodyAggAux_f2_f9
GROUP BY 1, 2;

-- Interacting with table synalog_home.Graph_Reach_sn_delta_f9

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_t0_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_t0_f9 ENGINE = Memory AS SELECT
  Graph_Reach_sn_delta_f9.a AS a,
  Graph_Reach_sn_delta_f9.b AS b
FROM
  synalog_home.Graph_Reach_sn_delta_f9 AS Graph_Reach_sn_delta_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Graph_Reach_sn_t0_f9

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_t1_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_t1_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_MultBodyAggAux_f3_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t0_f9.a AS a,
      t_2_Local.b AS b
    FROM
      synalog_home.Graph_Reach_sn_t0_f9 AS Graph_Reach_sn_t0_f9, t_1_Local AS t_2_Local
    WHERE
      (t_2_Local.a = Graph_Reach_sn_t0_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_sn_r1_f9 AS (SELECT
  Graph_Reach_MultBodyAggAux_f3_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f3_f9.b AS b
FROM
  t_1_Graph_Reach_MultBodyAggAux_f3_f9 AS Graph_Reach_MultBodyAggAux_f3_f9
GROUP BY 1, 2)
SELECT
  Graph_Reach_sn_r1_f9.a AS a,
  Graph_Reach_sn_r1_f9.b AS b
FROM
  t_0_Graph_Reach_sn_r1_f9 AS Graph_Reach_sn_r1_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Graph_Reach_sn_t1_f9

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_t2_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_t2_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_MultBodyAggAux_f4_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t1_f9.a AS a,
      t_2_Local.b AS b
    FROM
      synalog_home.Graph_Reach_sn_t1_f9 AS Graph_Reach_sn_t1_f9, t_1_Local AS t_2_Local
    WHERE
      (t_2_Local.a = Graph_Reach_sn_t1_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_sn_r2_f9 AS (SELECT
  Graph_Reach_MultBodyAggAux_f4_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f4_f9.b AS b
FROM
  t_1_Graph_Reach_MultBodyAggAux_f4_f9 AS Graph_Reach_MultBodyAggAux_f4_f9
GROUP BY 1, 2)
SELECT
  Graph_Reach_sn_r2_f9.a AS a,
  Graph_Reach_sn_r2_f9.b AS b
FROM
  t_0_Graph_Reach_sn_r2_f9 AS Graph_Reach_sn_r2_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Graph_Reach_sn_t2_f9

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_t3_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_t3_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_MultBodyAggAux_f5_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t2_f9.a AS a,
      t_2_Local.b AS b
    FROM
      synalog_home.Graph_Reach_sn_t2_f9 AS Graph_Reach_sn_t2_f9, t_1_Local AS t_2_Local
    WHERE
      (t_2_Local.a = Graph_Reach_sn_t2_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_sn_r3_f9 AS (SELECT
  Graph_Reach_MultBodyAggAux_f5_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f5_f9.b AS b
FROM
  t_1_Graph_Reach_MultBodyAggAux_f5_f9 AS Graph_Reach_MultBodyAggAux_f5_f9
GROUP BY 1, 2)
SELECT
  Graph_Reach_sn_r3_f9.a AS a,
  Graph_Reach_sn_r3_f9.b AS b
FROM
  t_0_Graph_Reach_sn_r3_f9 AS Graph_Reach_sn_r3_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Graph_Reach_sn_t3_f9

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_t4_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_t4_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_MultBodyAggAux_f6_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t3_f9.a AS a,
      t_2_Local.b AS b
    FROM
      synalog_home.Graph_Reach_sn_t3_f9 AS Graph_Reach_sn_t3_f9, t_1_Local AS t_2_Local
    WHERE
      (t_2_Local.a = Graph_Reach_sn_t3_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_sn_r4_f9 AS (SELECT
  Graph_Reach_MultBodyAggAux_f6_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f6_f9.b AS b
FROM
  t_1_Graph_Reach_MultBodyAggAux_f6_f9 AS Graph_Reach_MultBodyAggAux_f6_f9
GROUP BY 1, 2)
SELECT
  Graph_Reach_sn_r4_f9.a AS a,
  Graph_Reach_sn_r4_f9.b AS b
FROM
  t_0_Graph_Reach_sn_r4_f9 AS Graph_Reach_sn_r4_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Graph_Reach_sn_t4_f9

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_t5_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_t5_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_MultBodyAggAux_f7_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t4_f9.a AS a,
      t_2_Local.b AS b
    FROM
      synalog_home.Graph_Reach_sn_t4_f9 AS Graph_Reach_sn_t4_f9, t_1_Local AS t_2_Local
    WHERE
      (t_2_Local.a = Graph_Reach_sn_t4_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_sn_r5_f9 AS (SELECT
  Graph_Reach_MultBodyAggAux_f7_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f7_f9.b AS b
FROM
  t_1_Graph_Reach_MultBodyAggAux_f7_f9 AS Graph_Reach_MultBodyAggAux_f7_f9
GROUP BY 1, 2)
SELECT
  Graph_Reach_sn_r5_f9.a AS a,
  Graph_Reach_sn_r5_f9.b AS b
FROM
  t_0_Graph_Reach_sn_r5_f9 AS Graph_Reach_sn_r5_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Graph_Reach_sn_t5_f9

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_full_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_full_f9 ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      Graph_Reach_sn_delta_f9.a AS a,
      Graph_Reach_sn_delta_f9.b AS b
    FROM
      synalog_home.Graph_Reach_sn_delta_f9 AS Graph_Reach_sn_delta_f9
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t1_f9.a AS a,
      Graph_Reach_sn_t1_f9.b AS b
    FROM
      synalog_home.Graph_Reach_sn_t1_f9 AS Graph_Reach_sn_t1_f9
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t2_f9.a AS a,
      Graph_Reach_sn_t2_f9.b AS b
    FROM
      synalog_home.Graph_Reach_sn_t2_f9 AS Graph_Reach_sn_t2_f9
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t3_f9.a AS a,
      Graph_Reach_sn_t3_f9.b AS b
    FROM
      synalog_home.Graph_Reach_sn_t3_f9 AS Graph_Reach_sn_t3_f9
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t4_f9.a AS a,
      Graph_Reach_sn_t4_f9.b AS b
    FROM
      synalog_home.Graph_Reach_sn_t4_f9 AS Graph_Reach_sn_t4_f9
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t5_f9.a AS a,
      Graph_Reach_sn_t5_f9.b AS b
    FROM
      synalog_home.Graph_Reach_sn_t5_f9 AS Graph_Reach_sn_t5_f9
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.Graph_Reach_sn_full_f9

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_new_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_new_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_MultBodyAggAux_f8_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
   UNION ALL
  
    SELECT
      Graph_Reach_sn_delta_f9.a AS a,
      t_2_Local.b AS b
    FROM
      synalog_home.Graph_Reach_sn_delta_f9 AS Graph_Reach_sn_delta_f9, t_1_Local AS t_2_Local
    WHERE
      (t_2_Local.a = Graph_Reach_sn_delta_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_sn_step_f9 AS (SELECT
  Graph_Reach_MultBodyAggAux_f8_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f8_f9.b AS b
FROM
  t_1_Graph_Reach_MultBodyAggAux_f8_f9 AS Graph_Reach_MultBodyAggAux_f8_f9
GROUP BY 1, 2)
SELECT
  Graph_Reach_sn_step_f9.a AS a,
  Graph_Reach_sn_step_f9.b AS b
FROM
  t_0_Graph_Reach_sn_step_f9 AS Graph_Reach_sn_step_f9
WHERE
  NOT ((if(toTypeName(Graph_Reach_sn_step_f9.a) LIKE '%Float%' AND CAST(Graph_Reach_sn_step_f9.a AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_step_f9.a AS Nullable(String))), if(toTypeName(Graph_Reach_sn_step_f9.b) LIKE '%Float%' AND CAST(Graph_Reach_sn_step_f9.b AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_step_f9.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Graph_Reach_sn_full_f9.a AS synalog_k0,
    Graph_Reach_sn_full_f9.b AS synalog_k1
  FROM
    synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.Graph_Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_delta_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_delta_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_MultBodyAggAux_f1_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
   UNION ALL
  
    SELECT
      Graph_Reach_sn_new_f9.a AS a,
      t_2_Local.b AS b
    FROM
      synalog_home.Graph_Reach_sn_new_f9 AS Graph_Reach_sn_new_f9, t_1_Local AS t_2_Local
    WHERE
      (t_2_Local.a = Graph_Reach_sn_new_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_sn_back_step_f9 AS (SELECT
  Graph_Reach_MultBodyAggAux_f1_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f1_f9.b AS b
FROM
  t_1_Graph_Reach_MultBodyAggAux_f1_f9 AS Graph_Reach_MultBodyAggAux_f1_f9
GROUP BY 1, 2)
SELECT
  Graph_Reach_sn_back_step_f9.a AS a,
  Graph_Reach_sn_back_step_f9.b AS b
FROM
  t_0_Graph_Reach_sn_back_step_f9 AS Graph_Reach_sn_back_step_f9
WHERE
  NOT ((if(toTypeName(Graph_Reach_sn_back_step_f9.a) LIKE '%Float%' AND CAST(Graph_Reach_sn_back_step_f9.a AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_back_step_f9.a AS Nullable(String))), if(toTypeName(Graph_Reach_sn_back_step_f9.b) LIKE '%Float%' AND CAST(Graph_Reach_sn_back_step_f9.b AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_back_step_f9.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Graph_Reach_sn_full_f9.a AS synalog_k0,
    Graph_Reach_sn_full_f9.b AS synalog_k1
  FROM
    synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.Graph_Reach_sn_delta_f9;

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_new_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_new_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_MultBodyAggAux_f8_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
   UNION ALL
  
    SELECT
      Graph_Reach_sn_delta_f9.a AS a,
      t_2_Local.b AS b
    FROM
      synalog_home.Graph_Reach_sn_delta_f9 AS Graph_Reach_sn_delta_f9, t_1_Local AS t_2_Local
    WHERE
      (t_2_Local.a = Graph_Reach_sn_delta_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_sn_step_f9 AS (SELECT
  Graph_Reach_MultBodyAggAux_f8_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f8_f9.b AS b
FROM
  t_1_Graph_Reach_MultBodyAggAux_f8_f9 AS Graph_Reach_MultBodyAggAux_f8_f9
GROUP BY 1, 2)
SELECT
  Graph_Reach_sn_step_f9.a AS a,
  Graph_Reach_sn_step_f9.b AS b
FROM
  t_0_Graph_Reach_sn_step_f9 AS Graph_Reach_sn_step_f9
WHERE
  NOT ((if(toTypeName(Graph_Reach_sn_step_f9.a) LIKE '%Float%' AND CAST(Graph_Reach_sn_step_f9.a AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_step_f9.a AS Nullable(String))), if(toTypeName(Graph_Reach_sn_step_f9.b) LIKE '%Float%' AND CAST(Graph_Reach_sn_step_f9.b AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_step_f9.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Graph_Reach_sn_full_f9.a AS synalog_k0,
    Graph_Reach_sn_full_f9.b AS synalog_k1
  FROM
    synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.Graph_Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_delta_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_delta_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_MultBodyAggAux_f1_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
   UNION ALL
  
    SELECT
      Graph_Reach_sn_new_f9.a AS a,
      t_2_Local.b AS b
    FROM
      synalog_home.Graph_Reach_sn_new_f9 AS Graph_Reach_sn_new_f9, t_1_Local AS t_2_Local
    WHERE
      (t_2_Local.a = Graph_Reach_sn_new_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_sn_back_step_f9 AS (SELECT
  Graph_Reach_MultBodyAggAux_f1_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f1_f9.b AS b
FROM
  t_1_Graph_Reach_MultBodyAggAux_f1_f9 AS Graph_Reach_MultBodyAggAux_f1_f9
GROUP BY 1, 2)
SELECT
  Graph_Reach_sn_back_step_f9.a AS a,
  Graph_Reach_sn_back_step_f9.b AS b
FROM
  t_0_Graph_Reach_sn_back_step_f9 AS Graph_Reach_sn_back_step_f9
WHERE
  NOT ((if(toTypeName(Graph_Reach_sn_back_step_f9.a) LIKE '%Float%' AND CAST(Graph_Reach_sn_back_step_f9.a AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_back_step_f9.a AS Nullable(String))), if(toTypeName(Graph_Reach_sn_back_step_f9.b) LIKE '%Float%' AND CAST(Graph_Reach_sn_back_step_f9.b AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_back_step_f9.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Graph_Reach_sn_full_f9.a AS synalog_k0,
    Graph_Reach_sn_full_f9.b AS synalog_k1
  FROM
    synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.Graph_Reach_sn_delta_f9;

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_new_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_new_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_MultBodyAggAux_f8_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
   UNION ALL
  
    SELECT
      Graph_Reach_sn_delta_f9.a AS a,
      t_2_Local.b AS b
    FROM
      synalog_home.Graph_Reach_sn_delta_f9 AS Graph_Reach_sn_delta_f9, t_1_Local AS t_2_Local
    WHERE
      (t_2_Local.a = Graph_Reach_sn_delta_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_sn_step_f9 AS (SELECT
  Graph_Reach_MultBodyAggAux_f8_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f8_f9.b AS b
FROM
  t_1_Graph_Reach_MultBodyAggAux_f8_f9 AS Graph_Reach_MultBodyAggAux_f8_f9
GROUP BY 1, 2)
SELECT
  Graph_Reach_sn_step_f9.a AS a,
  Graph_Reach_sn_step_f9.b AS b
FROM
  t_0_Graph_Reach_sn_step_f9 AS Graph_Reach_sn_step_f9
WHERE
  NOT ((if(toTypeName(Graph_Reach_sn_step_f9.a) LIKE '%Float%' AND CAST(Graph_Reach_sn_step_f9.a AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_step_f9.a AS Nullable(String))), if(toTypeName(Graph_Reach_sn_step_f9.b) LIKE '%Float%' AND CAST(Graph_Reach_sn_step_f9.b AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_step_f9.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Graph_Reach_sn_full_f9.a AS synalog_k0,
    Graph_Reach_sn_full_f9.b AS synalog_k1
  FROM
    synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.Graph_Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_delta_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_delta_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_MultBodyAggAux_f1_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
   UNION ALL
  
    SELECT
      Graph_Reach_sn_new_f9.a AS a,
      t_2_Local.b AS b
    FROM
      synalog_home.Graph_Reach_sn_new_f9 AS Graph_Reach_sn_new_f9, t_1_Local AS t_2_Local
    WHERE
      (t_2_Local.a = Graph_Reach_sn_new_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_sn_back_step_f9 AS (SELECT
  Graph_Reach_MultBodyAggAux_f1_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f1_f9.b AS b
FROM
  t_1_Graph_Reach_MultBodyAggAux_f1_f9 AS Graph_Reach_MultBodyAggAux_f1_f9
GROUP BY 1, 2)
SELECT
  Graph_Reach_sn_back_step_f9.a AS a,
  Graph_Reach_sn_back_step_f9.b AS b
FROM
  t_0_Graph_Reach_sn_back_step_f9 AS Graph_Reach_sn_back_step_f9
WHERE
  NOT ((if(toTypeName(Graph_Reach_sn_back_step_f9.a) LIKE '%Float%' AND CAST(Graph_Reach_sn_back_step_f9.a AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_back_step_f9.a AS Nullable(String))), if(toTypeName(Graph_Reach_sn_back_step_f9.b) LIKE '%Float%' AND CAST(Graph_Reach_sn_back_step_f9.b AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_back_step_f9.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Graph_Reach_sn_full_f9.a AS synalog_k0,
    Graph_Reach_sn_full_f9.b AS synalog_k1
  FROM
    synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.Graph_Reach_sn_delta_f9;

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_new_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_new_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_MultBodyAggAux_f8_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
   UNION ALL
  
    SELECT
      Graph_Reach_sn_delta_f9.a AS a,
      t_2_Local.b AS b
    FROM
      synalog_home.Graph_Reach_sn_delta_f9 AS Graph_Reach_sn_delta_f9, t_1_Local AS t_2_Local
    WHERE
      (t_2_Local.a = Graph_Reach_sn_delta_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_sn_step_f9 AS (SELECT
  Graph_Reach_MultBodyAggAux_f8_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f8_f9.b AS b
FROM
  t_1_Graph_Reach_MultBodyAggAux_f8_f9 AS Graph_Reach_MultBodyAggAux_f8_f9
GROUP BY 1, 2)
SELECT
  Graph_Reach_sn_step_f9.a AS a,
  Graph_Reach_sn_step_f9.b AS b
FROM
  t_0_Graph_Reach_sn_step_f9 AS Graph_Reach_sn_step_f9
WHERE
  NOT ((if(toTypeName(Graph_Reach_sn_step_f9.a) LIKE '%Float%' AND CAST(Graph_Reach_sn_step_f9.a AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_step_f9.a AS Nullable(String))), if(toTypeName(Graph_Reach_sn_step_f9.b) LIKE '%Float%' AND CAST(Graph_Reach_sn_step_f9.b AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_step_f9.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Graph_Reach_sn_full_f9.a AS synalog_k0,
    Graph_Reach_sn_full_f9.b AS synalog_k1
  FROM
    synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.Graph_Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.Graph_Reach_sn_delta_f9;
CREATE TABLE synalog_home.Graph_Reach_sn_delta_f9 ENGINE = Memory AS WITH t_1_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_MultBodyAggAux_f1_f9 AS (SELECT * FROM (
  
    SELECT
      Local.a AS a,
      Local.b AS b
    FROM
      t_1_Local AS Local
   UNION ALL
  
    SELECT
      Graph_Reach_sn_new_f9.a AS a,
      t_2_Local.b AS b
    FROM
      synalog_home.Graph_Reach_sn_new_f9 AS Graph_Reach_sn_new_f9, t_1_Local AS t_2_Local
    WHERE
      (t_2_Local.a = Graph_Reach_sn_new_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Graph_Reach_sn_back_step_f9 AS (SELECT
  Graph_Reach_MultBodyAggAux_f1_f9.a AS a,
  Graph_Reach_MultBodyAggAux_f1_f9.b AS b
FROM
  t_1_Graph_Reach_MultBodyAggAux_f1_f9 AS Graph_Reach_MultBodyAggAux_f1_f9
GROUP BY 1, 2)
SELECT
  Graph_Reach_sn_back_step_f9.a AS a,
  Graph_Reach_sn_back_step_f9.b AS b
FROM
  t_0_Graph_Reach_sn_back_step_f9 AS Graph_Reach_sn_back_step_f9
WHERE
  NOT ((if(toTypeName(Graph_Reach_sn_back_step_f9.a) LIKE '%Float%' AND CAST(Graph_Reach_sn_back_step_f9.a AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_back_step_f9.a AS Nullable(String))), if(toTypeName(Graph_Reach_sn_back_step_f9.b) LIKE '%Float%' AND CAST(Graph_Reach_sn_back_step_f9.b AS Nullable(String)) = '-0', '0', CAST(Graph_Reach_sn_back_step_f9.b AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Graph_Reach_sn_full_f9.a AS synalog_k0,
    Graph_Reach_sn_full_f9.b AS synalog_k1
  FROM
    synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
  GROUP BY 1, 2) AS synalog_m))
GROUP BY 1, 2;

INSERT INTO synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.Graph_Reach_sn_delta_f9;

SELECT
  Graph_Reach_sn_full_f9.b AS b
FROM
  synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
WHERE
  ('x' = Graph_Reach_sn_full_f9.a) ORDER BY b;