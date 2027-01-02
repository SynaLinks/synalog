-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_delta_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_delta_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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

-- Interacting with table synalog_home.synalog_home.Graph_Reach_sn_delta_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_t0_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_t0_f9 AS SELECT
  Graph_Reach_sn_delta_f9.a AS a,
  Graph_Reach_sn_delta_f9.b AS b
FROM
  synalog_home.synalog_home.Graph_Reach_sn_delta_f9 AS Graph_Reach_sn_delta_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Graph_Reach_sn_t0_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_t1_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_t1_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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
      synalog_home.synalog_home.Graph_Reach_sn_t0_f9 AS Graph_Reach_sn_t0_f9, t_1_Local AS t_2_Local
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

-- Interacting with table synalog_home.synalog_home.Graph_Reach_sn_t1_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_t2_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_t2_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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
      synalog_home.synalog_home.Graph_Reach_sn_t1_f9 AS Graph_Reach_sn_t1_f9, t_1_Local AS t_2_Local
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

-- Interacting with table synalog_home.synalog_home.Graph_Reach_sn_t2_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_t3_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_t3_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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
      synalog_home.synalog_home.Graph_Reach_sn_t2_f9 AS Graph_Reach_sn_t2_f9, t_1_Local AS t_2_Local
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

-- Interacting with table synalog_home.synalog_home.Graph_Reach_sn_t3_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_t4_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_t4_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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
      synalog_home.synalog_home.Graph_Reach_sn_t3_f9 AS Graph_Reach_sn_t3_f9, t_1_Local AS t_2_Local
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

-- Interacting with table synalog_home.synalog_home.Graph_Reach_sn_t4_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_t5_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_t5_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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
      synalog_home.synalog_home.Graph_Reach_sn_t4_f9 AS Graph_Reach_sn_t4_f9, t_1_Local AS t_2_Local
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

-- Interacting with table synalog_home.synalog_home.Graph_Reach_sn_t5_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_full_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_full_f9 AS SELECT * FROM (
  
    SELECT
      Graph_Reach_sn_delta_f9.a AS a,
      Graph_Reach_sn_delta_f9.b AS b
    FROM
      synalog_home.synalog_home.Graph_Reach_sn_delta_f9 AS Graph_Reach_sn_delta_f9
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t1_f9.a AS a,
      Graph_Reach_sn_t1_f9.b AS b
    FROM
      synalog_home.synalog_home.Graph_Reach_sn_t1_f9 AS Graph_Reach_sn_t1_f9
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t2_f9.a AS a,
      Graph_Reach_sn_t2_f9.b AS b
    FROM
      synalog_home.synalog_home.Graph_Reach_sn_t2_f9 AS Graph_Reach_sn_t2_f9
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t3_f9.a AS a,
      Graph_Reach_sn_t3_f9.b AS b
    FROM
      synalog_home.synalog_home.Graph_Reach_sn_t3_f9 AS Graph_Reach_sn_t3_f9
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t4_f9.a AS a,
      Graph_Reach_sn_t4_f9.b AS b
    FROM
      synalog_home.synalog_home.Graph_Reach_sn_t4_f9 AS Graph_Reach_sn_t4_f9
   UNION ALL
  
    SELECT
      Graph_Reach_sn_t5_f9.a AS a,
      Graph_Reach_sn_t5_f9.b AS b
    FROM
      synalog_home.synalog_home.Graph_Reach_sn_t5_f9 AS Graph_Reach_sn_t5_f9
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.Graph_Reach_sn_full_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_new_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_new_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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
      synalog_home.synalog_home.Graph_Reach_sn_delta_f9 AS Graph_Reach_sn_delta_f9, t_1_Local AS t_2_Local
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
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Graph_Reach_sn_step_f9.a AS synalog_v0,
      Graph_Reach_sn_step_f9.b AS synalog_v1
    FROM
      t_0_Graph_Reach_sn_step_f9 AS Graph_Reach_sn_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
    WHERE
      (Graph_Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Graph_Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Graph_Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_delta_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_delta_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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
      synalog_home.synalog_home.Graph_Reach_sn_new_f9 AS Graph_Reach_sn_new_f9, t_1_Local AS t_2_Local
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
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Graph_Reach_sn_back_step_f9.a AS synalog_v0,
      Graph_Reach_sn_back_step_f9.b AS synalog_v1
    FROM
      t_0_Graph_Reach_sn_back_step_f9 AS Graph_Reach_sn_back_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
    WHERE
      (Graph_Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Graph_Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Graph_Reach_sn_delta_f9;

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_new_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_new_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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
      synalog_home.synalog_home.Graph_Reach_sn_delta_f9 AS Graph_Reach_sn_delta_f9, t_1_Local AS t_2_Local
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
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Graph_Reach_sn_step_f9.a AS synalog_v0,
      Graph_Reach_sn_step_f9.b AS synalog_v1
    FROM
      t_0_Graph_Reach_sn_step_f9 AS Graph_Reach_sn_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
    WHERE
      (Graph_Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Graph_Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Graph_Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_delta_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_delta_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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
      synalog_home.synalog_home.Graph_Reach_sn_new_f9 AS Graph_Reach_sn_new_f9, t_1_Local AS t_2_Local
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
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Graph_Reach_sn_back_step_f9.a AS synalog_v0,
      Graph_Reach_sn_back_step_f9.b AS synalog_v1
    FROM
      t_0_Graph_Reach_sn_back_step_f9 AS Graph_Reach_sn_back_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
    WHERE
      (Graph_Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Graph_Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Graph_Reach_sn_delta_f9;

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_new_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_new_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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
      synalog_home.synalog_home.Graph_Reach_sn_delta_f9 AS Graph_Reach_sn_delta_f9, t_1_Local AS t_2_Local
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
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Graph_Reach_sn_step_f9.a AS synalog_v0,
      Graph_Reach_sn_step_f9.b AS synalog_v1
    FROM
      t_0_Graph_Reach_sn_step_f9 AS Graph_Reach_sn_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
    WHERE
      (Graph_Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Graph_Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Graph_Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_delta_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_delta_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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
      synalog_home.synalog_home.Graph_Reach_sn_new_f9 AS Graph_Reach_sn_new_f9, t_1_Local AS t_2_Local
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
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Graph_Reach_sn_back_step_f9.a AS synalog_v0,
      Graph_Reach_sn_back_step_f9.b AS synalog_v1
    FROM
      t_0_Graph_Reach_sn_back_step_f9 AS Graph_Reach_sn_back_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
    WHERE
      (Graph_Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Graph_Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Graph_Reach_sn_delta_f9;

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_new_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_new_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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
      synalog_home.synalog_home.Graph_Reach_sn_delta_f9 AS Graph_Reach_sn_delta_f9, t_1_Local AS t_2_Local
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
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Graph_Reach_sn_step_f9.a AS synalog_v0,
      Graph_Reach_sn_step_f9.b AS synalog_v1
    FROM
      t_0_Graph_Reach_sn_step_f9 AS Graph_Reach_sn_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
    WHERE
      (Graph_Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Graph_Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Graph_Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.synalog_home.Graph_Reach_sn_delta_f9;
CREATE TABLE synalog_home.synalog_home.Graph_Reach_sn_delta_f9 AS WITH t_1_Local AS (SELECT * FROM (
  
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
      synalog_home.synalog_home.Graph_Reach_sn_new_f9 AS Graph_Reach_sn_new_f9, t_1_Local AS t_2_Local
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
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Graph_Reach_sn_back_step_f9.a AS synalog_v0,
      Graph_Reach_sn_back_step_f9.b AS synalog_v1
    FROM
      t_0_Graph_Reach_sn_back_step_f9 AS Graph_Reach_sn_back_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
    WHERE
      (Graph_Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Graph_Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Graph_Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Graph_Reach_sn_delta_f9;

SELECT
  Graph_Reach_sn_full_f9.b AS b
FROM
  synalog_home.synalog_home.Graph_Reach_sn_full_f9 AS Graph_Reach_sn_full_f9
WHERE
  ('x' = Graph_Reach_sn_full_f9.a) ORDER BY b;