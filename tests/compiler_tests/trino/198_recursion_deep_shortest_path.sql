-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.synalog_home.Hop_sn_delta AS WITH t_0_Hop_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Hop_MultBodyAggAux_f2.node AS node,
  Hop_MultBodyAggAux_f2.d AS d
FROM
  t_0_Hop_MultBodyAggAux_f2 AS Hop_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.synalog_home.Hop_sn_delta

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_t0;
CREATE TABLE synalog_home.synalog_home.Hop_sn_t0 AS SELECT
  Hop_sn_delta.node AS node,
  Hop_sn_delta.d AS d
FROM
  synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Hop_sn_t0

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_t1;
CREATE TABLE synalog_home.synalog_home.Hop_sn_t1 AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_t0.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_t0 AS Hop_sn_t0, t_2_Edge AS Edge
    WHERE
      (Hop_sn_t0.d < 5) AND
      (Edge.a = Hop_sn_t0.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_r1 AS (SELECT
  Hop_MultBodyAggAux_f3.node AS node,
  Hop_MultBodyAggAux_f3.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f3 AS Hop_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  Hop_sn_r1.node AS node,
  Hop_sn_r1.d AS d
FROM
  t_0_Hop_sn_r1 AS Hop_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Hop_sn_t1

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_t2;
CREATE TABLE synalog_home.synalog_home.Hop_sn_t2 AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_t1.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_t1 AS Hop_sn_t1, t_2_Edge AS Edge
    WHERE
      (Hop_sn_t1.d < 5) AND
      (Edge.a = Hop_sn_t1.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_r2 AS (SELECT
  Hop_MultBodyAggAux_f4.node AS node,
  Hop_MultBodyAggAux_f4.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f4 AS Hop_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  Hop_sn_r2.node AS node,
  Hop_sn_r2.d AS d
FROM
  t_0_Hop_sn_r2 AS Hop_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Hop_sn_t2

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_t3;
CREATE TABLE synalog_home.synalog_home.Hop_sn_t3 AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_t2.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_t2 AS Hop_sn_t2, t_2_Edge AS Edge
    WHERE
      (Hop_sn_t2.d < 5) AND
      (Edge.a = Hop_sn_t2.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_r3 AS (SELECT
  Hop_MultBodyAggAux_f5.node AS node,
  Hop_MultBodyAggAux_f5.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f5 AS Hop_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  Hop_sn_r3.node AS node,
  Hop_sn_r3.d AS d
FROM
  t_0_Hop_sn_r3 AS Hop_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Hop_sn_t3

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_t4;
CREATE TABLE synalog_home.synalog_home.Hop_sn_t4 AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_t3.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_t3 AS Hop_sn_t3, t_2_Edge AS Edge
    WHERE
      (Hop_sn_t3.d < 5) AND
      (Edge.a = Hop_sn_t3.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_r4 AS (SELECT
  Hop_MultBodyAggAux_f6.node AS node,
  Hop_MultBodyAggAux_f6.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f6 AS Hop_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  Hop_sn_r4.node AS node,
  Hop_sn_r4.d AS d
FROM
  t_0_Hop_sn_r4 AS Hop_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Hop_sn_t4

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_t5;
CREATE TABLE synalog_home.synalog_home.Hop_sn_t5 AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_t4.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_t4 AS Hop_sn_t4, t_2_Edge AS Edge
    WHERE
      (Hop_sn_t4.d < 5) AND
      (Edge.a = Hop_sn_t4.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_r5 AS (SELECT
  Hop_MultBodyAggAux_f7.node AS node,
  Hop_MultBodyAggAux_f7.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f7 AS Hop_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  Hop_sn_r5.node AS node,
  Hop_sn_r5.d AS d
FROM
  t_0_Hop_sn_r5 AS Hop_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Hop_sn_t5

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_full;
CREATE TABLE synalog_home.synalog_home.Hop_sn_full AS SELECT * FROM (
  
    SELECT
      Hop_sn_delta.node AS node,
      Hop_sn_delta.d AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta
   UNION ALL
  
    SELECT
      Hop_sn_t1.node AS node,
      Hop_sn_t1.d AS d
    FROM
      synalog_home.synalog_home.Hop_sn_t1 AS Hop_sn_t1
   UNION ALL
  
    SELECT
      Hop_sn_t2.node AS node,
      Hop_sn_t2.d AS d
    FROM
      synalog_home.synalog_home.Hop_sn_t2 AS Hop_sn_t2
   UNION ALL
  
    SELECT
      Hop_sn_t3.node AS node,
      Hop_sn_t3.d AS d
    FROM
      synalog_home.synalog_home.Hop_sn_t3 AS Hop_sn_t3
   UNION ALL
  
    SELECT
      Hop_sn_t4.node AS node,
      Hop_sn_t4.d AS d
    FROM
      synalog_home.synalog_home.Hop_sn_t4 AS Hop_sn_t4
   UNION ALL
  
    SELECT
      Hop_sn_t5.node AS node,
      Hop_sn_t5.d AS d
    FROM
      synalog_home.synalog_home.Hop_sn_t5 AS Hop_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.Hop_sn_full

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.synalog_home.Hop_sn_new AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_delta.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_step.node AS synalog_v0,
      Hop_sn_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_step AS Hop_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.synalog_home.Hop_sn_delta AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_new.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_back_step.node AS synalog_v0,
      Hop_sn_back_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_back_step AS Hop_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.synalog_home.Hop_sn_new AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_delta.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_step.node AS synalog_v0,
      Hop_sn_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_step AS Hop_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.synalog_home.Hop_sn_delta AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_new.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_back_step.node AS synalog_v0,
      Hop_sn_back_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_back_step AS Hop_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.synalog_home.Hop_sn_new AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_delta.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_step.node AS synalog_v0,
      Hop_sn_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_step AS Hop_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.synalog_home.Hop_sn_delta AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_new.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_back_step.node AS synalog_v0,
      Hop_sn_back_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_back_step AS Hop_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.synalog_home.Hop_sn_new AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_delta.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_step.node AS synalog_v0,
      Hop_sn_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_step AS Hop_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.synalog_home.Hop_sn_delta AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_new.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_back_step.node AS synalog_v0,
      Hop_sn_back_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_back_step AS Hop_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.synalog_home.Hop_sn_new AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_delta.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_step.node AS synalog_v0,
      Hop_sn_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_step AS Hop_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.synalog_home.Hop_sn_delta AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_new.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_back_step.node AS synalog_v0,
      Hop_sn_back_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_back_step AS Hop_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.synalog_home.Hop_sn_new AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_delta.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_step.node AS synalog_v0,
      Hop_sn_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_step AS Hop_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.synalog_home.Hop_sn_delta AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_new.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_back_step.node AS synalog_v0,
      Hop_sn_back_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_back_step AS Hop_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.synalog_home.Hop_sn_new AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_delta.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_step.node AS synalog_v0,
      Hop_sn_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_step AS Hop_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.synalog_home.Hop_sn_delta AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_new.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_back_step.node AS synalog_v0,
      Hop_sn_back_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_back_step AS Hop_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.synalog_home.Hop_sn_new AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_delta.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_step.node AS synalog_v0,
      Hop_sn_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_step AS Hop_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.synalog_home.Hop_sn_delta AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_new.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_back_step.node AS synalog_v0,
      Hop_sn_back_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_back_step AS Hop_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.synalog_home.Hop_sn_new AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_delta.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_step.node AS synalog_v0,
      Hop_sn_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_step AS Hop_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.synalog_home.Hop_sn_delta AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_new.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_back_step.node AS synalog_v0,
      Hop_sn_back_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_back_step AS Hop_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.synalog_home.Hop_sn_new AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_delta.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_step.node AS synalog_v0,
      Hop_sn_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_step AS Hop_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.synalog_home.Hop_sn_delta AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_new.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_back_step.node AS synalog_v0,
      Hop_sn_back_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_back_step AS Hop_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.synalog_home.Hop_sn_new AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_delta.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_step.node AS synalog_v0,
      Hop_sn_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_step AS Hop_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.synalog_home.Hop_sn_delta AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_new.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_back_step.node AS synalog_v0,
      Hop_sn_back_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_back_step AS Hop_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.synalog_home.Hop_sn_new AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_delta.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_step.node AS synalog_v0,
      Hop_sn_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_step AS Hop_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_delta;
CREATE TABLE synalog_home.synalog_home.Hop_sn_delta AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_new.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_new AS Hop_sn_new, t_2_Edge AS Edge
    WHERE
      (Hop_sn_new.d < 5) AND
      (Edge.a = Hop_sn_new.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_back_step AS (SELECT
  Hop_MultBodyAggAux_f1.node AS node,
  Hop_MultBodyAggAux_f1.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f1 AS Hop_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_back_step.node AS synalog_v0,
      Hop_sn_back_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_back_step AS Hop_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Hop_sn_new;
CREATE TABLE synalog_home.synalog_home.Hop_sn_new AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS node,
      0 AS d
   UNION ALL
  
    SELECT
      Edge.b AS node,
      ((Hop_sn_delta.d) + (1)) AS d
    FROM
      synalog_home.synalog_home.Hop_sn_delta AS Hop_sn_delta, t_2_Edge AS Edge
    WHERE
      (Hop_sn_delta.d < 5) AND
      (Edge.a = Hop_sn_delta.node)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hop_sn_step AS (SELECT
  Hop_MultBodyAggAux_f8.node AS node,
  Hop_MultBodyAggAux_f8.d AS d
FROM
  t_1_Hop_MultBodyAggAux_f8 AS Hop_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS node,
  synalog_computed.synalog_v1 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      Hop_sn_step.node AS synalog_v0,
      Hop_sn_step.d AS synalog_v1
    FROM
      t_0_Hop_sn_step AS Hop_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
    WHERE
      (Hop_sn_full.node IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Hop_sn_full.d IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Hop_sn_full SELECT * FROM synalog_home.synalog_home.Hop_sn_new;

SELECT
  Hop_sn_full.node AS node,
  MIN(Hop_sn_full.d) AS d
FROM
  synalog_home.synalog_home.Hop_sn_full AS Hop_sn_full
GROUP BY 1 ORDER BY node;