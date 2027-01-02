-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Route;
CREATE TABLE synalog_home.synalog_home.Route AS WITH t_0_Ship AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'acme' AS client,
      'paris' AS src,
      'lyon' AS dst,
      12 AS kg,
      'dhl' AS carrier
   UNION ALL
  
    SELECT
      2 AS id,
      'acme' AS client,
      'lyon' AS src,
      'nice' AS dst,
      5 AS kg,
      'ups' AS carrier
   UNION ALL
  
    SELECT
      3 AS id,
      'bolt' AS client,
      'paris' AS src,
      'nice' AS dst,
      30 AS kg,
      'dhl' AS carrier
   UNION ALL
  
    SELECT
      4 AS id,
      'bolt' AS client,
      'nice' AS src,
      'rome' AS dst,
      8 AS kg,
      'fedex' AS carrier
   UNION ALL
  
    SELECT
      5 AS id,
      'cora' AS client,
      'rome' AS src,
      'milan' AS dst,
      14 AS kg,
      'ups' AS carrier
   UNION ALL
  
    SELECT
      6 AS id,
      'cora' AS client,
      'milan' AS src,
      'paris' AS dst,
      3 AS kg,
      'dhl' AS carrier
   UNION ALL
  
    SELECT
      7 AS id,
      'acme' AS client,
      'paris' AS src,
      'rome' AS dst,
      22 AS kg,
      'fedex' AS carrier
   UNION ALL
  
    SELECT
      8 AS id,
      'dune' AS client,
      'lyon' AS src,
      'paris' AS dst,
      9 AS kg,
      'ups' AS carrier
   UNION ALL
  
    SELECT
      9 AS id,
      'dune' AS client,
      'nice' AS src,
      'lyon' AS dst,
      11 AS kg,
      'dhl' AS carrier
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Ship.src AS a,
  Ship.dst AS b
FROM
  t_0_Ship AS Ship
WHERE
  (Ship.carrier = 'dhl');

-- Interacting with table synalog_home.synalog_home.Route

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta_f9 AS WITH t_0_Reach_MultBodyAggAux_f2_f9 AS (SELECT * FROM (
  
    SELECT
      Route.a AS a,
      Route.b AS b
    FROM
      synalog_home.synalog_home.Route AS Route
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Reach_MultBodyAggAux_f2_f9.a AS a,
  Reach_MultBodyAggAux_f2_f9.b AS b
FROM
  t_0_Reach_MultBodyAggAux_f2_f9 AS Reach_MultBodyAggAux_f2_f9
GROUP BY 1, 2;

-- Interacting with table synalog_home.synalog_home.Reach_sn_delta_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_t0_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_t0_f9 AS SELECT
  Reach_sn_delta_f9.a AS a,
  Reach_sn_delta_f9.b AS b
FROM
  synalog_home.synalog_home.Reach_sn_delta_f9 AS Reach_sn_delta_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Reach_sn_t0_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_t1_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_t1_f9 AS WITH t_1_Reach_MultBodyAggAux_f3_f9 AS (SELECT * FROM (
  
    SELECT
      Route.a AS a,
      Route.b AS b
    FROM
      synalog_home.synalog_home.Route AS Route
   UNION ALL
  
    SELECT
      Reach_sn_t0_f9.a AS a,
      t_2_Route.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_t0_f9 AS Reach_sn_t0_f9, synalog_home.synalog_home.Route AS t_2_Route
    WHERE
      (t_2_Route.a = Reach_sn_t0_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r1_f9 AS (SELECT
  Reach_MultBodyAggAux_f3_f9.a AS a,
  Reach_MultBodyAggAux_f3_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f3_f9 AS Reach_MultBodyAggAux_f3_f9
GROUP BY 1, 2)
SELECT
  Reach_sn_r1_f9.a AS a,
  Reach_sn_r1_f9.b AS b
FROM
  t_0_Reach_sn_r1_f9 AS Reach_sn_r1_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Reach_sn_t1_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_t2_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_t2_f9 AS WITH t_1_Reach_MultBodyAggAux_f4_f9 AS (SELECT * FROM (
  
    SELECT
      Route.a AS a,
      Route.b AS b
    FROM
      synalog_home.synalog_home.Route AS Route
   UNION ALL
  
    SELECT
      Reach_sn_t1_f9.a AS a,
      t_2_Route.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_t1_f9 AS Reach_sn_t1_f9, synalog_home.synalog_home.Route AS t_2_Route
    WHERE
      (t_2_Route.a = Reach_sn_t1_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r2_f9 AS (SELECT
  Reach_MultBodyAggAux_f4_f9.a AS a,
  Reach_MultBodyAggAux_f4_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f4_f9 AS Reach_MultBodyAggAux_f4_f9
GROUP BY 1, 2)
SELECT
  Reach_sn_r2_f9.a AS a,
  Reach_sn_r2_f9.b AS b
FROM
  t_0_Reach_sn_r2_f9 AS Reach_sn_r2_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Reach_sn_t2_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_t3_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_t3_f9 AS WITH t_1_Reach_MultBodyAggAux_f5_f9 AS (SELECT * FROM (
  
    SELECT
      Route.a AS a,
      Route.b AS b
    FROM
      synalog_home.synalog_home.Route AS Route
   UNION ALL
  
    SELECT
      Reach_sn_t2_f9.a AS a,
      t_2_Route.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_t2_f9 AS Reach_sn_t2_f9, synalog_home.synalog_home.Route AS t_2_Route
    WHERE
      (t_2_Route.a = Reach_sn_t2_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r3_f9 AS (SELECT
  Reach_MultBodyAggAux_f5_f9.a AS a,
  Reach_MultBodyAggAux_f5_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f5_f9 AS Reach_MultBodyAggAux_f5_f9
GROUP BY 1, 2)
SELECT
  Reach_sn_r3_f9.a AS a,
  Reach_sn_r3_f9.b AS b
FROM
  t_0_Reach_sn_r3_f9 AS Reach_sn_r3_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Reach_sn_t3_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_t4_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_t4_f9 AS WITH t_1_Reach_MultBodyAggAux_f6_f9 AS (SELECT * FROM (
  
    SELECT
      Route.a AS a,
      Route.b AS b
    FROM
      synalog_home.synalog_home.Route AS Route
   UNION ALL
  
    SELECT
      Reach_sn_t3_f9.a AS a,
      t_2_Route.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_t3_f9 AS Reach_sn_t3_f9, synalog_home.synalog_home.Route AS t_2_Route
    WHERE
      (t_2_Route.a = Reach_sn_t3_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r4_f9 AS (SELECT
  Reach_MultBodyAggAux_f6_f9.a AS a,
  Reach_MultBodyAggAux_f6_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f6_f9 AS Reach_MultBodyAggAux_f6_f9
GROUP BY 1, 2)
SELECT
  Reach_sn_r4_f9.a AS a,
  Reach_sn_r4_f9.b AS b
FROM
  t_0_Reach_sn_r4_f9 AS Reach_sn_r4_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Reach_sn_t4_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_t5_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_t5_f9 AS WITH t_1_Reach_MultBodyAggAux_f7_f9 AS (SELECT * FROM (
  
    SELECT
      Route.a AS a,
      Route.b AS b
    FROM
      synalog_home.synalog_home.Route AS Route
   UNION ALL
  
    SELECT
      Reach_sn_t4_f9.a AS a,
      t_2_Route.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_t4_f9 AS Reach_sn_t4_f9, synalog_home.synalog_home.Route AS t_2_Route
    WHERE
      (t_2_Route.a = Reach_sn_t4_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r5_f9 AS (SELECT
  Reach_MultBodyAggAux_f7_f9.a AS a,
  Reach_MultBodyAggAux_f7_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f7_f9 AS Reach_MultBodyAggAux_f7_f9
GROUP BY 1, 2)
SELECT
  Reach_sn_r5_f9.a AS a,
  Reach_sn_r5_f9.b AS b
FROM
  t_0_Reach_sn_r5_f9 AS Reach_sn_r5_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Reach_sn_t5_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_full_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_full_f9 AS SELECT * FROM (
  
    SELECT
      Reach_sn_delta_f9.a AS a,
      Reach_sn_delta_f9.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_delta_f9 AS Reach_sn_delta_f9
   UNION ALL
  
    SELECT
      Reach_sn_t1_f9.a AS a,
      Reach_sn_t1_f9.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_t1_f9 AS Reach_sn_t1_f9
   UNION ALL
  
    SELECT
      Reach_sn_t2_f9.a AS a,
      Reach_sn_t2_f9.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_t2_f9 AS Reach_sn_t2_f9
   UNION ALL
  
    SELECT
      Reach_sn_t3_f9.a AS a,
      Reach_sn_t3_f9.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_t3_f9 AS Reach_sn_t3_f9
   UNION ALL
  
    SELECT
      Reach_sn_t4_f9.a AS a,
      Reach_sn_t4_f9.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_t4_f9 AS Reach_sn_t4_f9
   UNION ALL
  
    SELECT
      Reach_sn_t5_f9.a AS a,
      Reach_sn_t5_f9.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_t5_f9 AS Reach_sn_t5_f9
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.Reach_sn_full_f9

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new_f9 AS WITH t_1_Reach_MultBodyAggAux_f8_f9 AS (SELECT * FROM (
  
    SELECT
      Route.a AS a,
      Route.b AS b
    FROM
      synalog_home.synalog_home.Route AS Route
   UNION ALL
  
    SELECT
      Reach_sn_delta_f9.a AS a,
      t_2_Route.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_delta_f9 AS Reach_sn_delta_f9, synalog_home.synalog_home.Route AS t_2_Route
    WHERE
      (t_2_Route.a = Reach_sn_delta_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step_f9 AS (SELECT
  Reach_MultBodyAggAux_f8_f9.a AS a,
  Reach_MultBodyAggAux_f8_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f8_f9 AS Reach_MultBodyAggAux_f8_f9
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step_f9.a AS synalog_v0,
      Reach_sn_step_f9.b AS synalog_v1
    FROM
      t_0_Reach_sn_step_f9 AS Reach_sn_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
    WHERE
      (Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta_f9 AS WITH t_1_Reach_MultBodyAggAux_f1_f9 AS (SELECT * FROM (
  
    SELECT
      Route.a AS a,
      Route.b AS b
    FROM
      synalog_home.synalog_home.Route AS Route
   UNION ALL
  
    SELECT
      Reach_sn_new_f9.a AS a,
      t_2_Route.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_new_f9 AS Reach_sn_new_f9, synalog_home.synalog_home.Route AS t_2_Route
    WHERE
      (t_2_Route.a = Reach_sn_new_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step_f9 AS (SELECT
  Reach_MultBodyAggAux_f1_f9.a AS a,
  Reach_MultBodyAggAux_f1_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f1_f9 AS Reach_MultBodyAggAux_f1_f9
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step_f9.a AS synalog_v0,
      Reach_sn_back_step_f9.b AS synalog_v1
    FROM
      t_0_Reach_sn_back_step_f9 AS Reach_sn_back_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
    WHERE
      (Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Reach_sn_delta_f9;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new_f9 AS WITH t_1_Reach_MultBodyAggAux_f8_f9 AS (SELECT * FROM (
  
    SELECT
      Route.a AS a,
      Route.b AS b
    FROM
      synalog_home.synalog_home.Route AS Route
   UNION ALL
  
    SELECT
      Reach_sn_delta_f9.a AS a,
      t_2_Route.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_delta_f9 AS Reach_sn_delta_f9, synalog_home.synalog_home.Route AS t_2_Route
    WHERE
      (t_2_Route.a = Reach_sn_delta_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step_f9 AS (SELECT
  Reach_MultBodyAggAux_f8_f9.a AS a,
  Reach_MultBodyAggAux_f8_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f8_f9 AS Reach_MultBodyAggAux_f8_f9
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step_f9.a AS synalog_v0,
      Reach_sn_step_f9.b AS synalog_v1
    FROM
      t_0_Reach_sn_step_f9 AS Reach_sn_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
    WHERE
      (Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta_f9 AS WITH t_1_Reach_MultBodyAggAux_f1_f9 AS (SELECT * FROM (
  
    SELECT
      Route.a AS a,
      Route.b AS b
    FROM
      synalog_home.synalog_home.Route AS Route
   UNION ALL
  
    SELECT
      Reach_sn_new_f9.a AS a,
      t_2_Route.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_new_f9 AS Reach_sn_new_f9, synalog_home.synalog_home.Route AS t_2_Route
    WHERE
      (t_2_Route.a = Reach_sn_new_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step_f9 AS (SELECT
  Reach_MultBodyAggAux_f1_f9.a AS a,
  Reach_MultBodyAggAux_f1_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f1_f9 AS Reach_MultBodyAggAux_f1_f9
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step_f9.a AS synalog_v0,
      Reach_sn_back_step_f9.b AS synalog_v1
    FROM
      t_0_Reach_sn_back_step_f9 AS Reach_sn_back_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
    WHERE
      (Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Reach_sn_delta_f9;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new_f9 AS WITH t_1_Reach_MultBodyAggAux_f8_f9 AS (SELECT * FROM (
  
    SELECT
      Route.a AS a,
      Route.b AS b
    FROM
      synalog_home.synalog_home.Route AS Route
   UNION ALL
  
    SELECT
      Reach_sn_delta_f9.a AS a,
      t_2_Route.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_delta_f9 AS Reach_sn_delta_f9, synalog_home.synalog_home.Route AS t_2_Route
    WHERE
      (t_2_Route.a = Reach_sn_delta_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step_f9 AS (SELECT
  Reach_MultBodyAggAux_f8_f9.a AS a,
  Reach_MultBodyAggAux_f8_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f8_f9 AS Reach_MultBodyAggAux_f8_f9
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step_f9.a AS synalog_v0,
      Reach_sn_step_f9.b AS synalog_v1
    FROM
      t_0_Reach_sn_step_f9 AS Reach_sn_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
    WHERE
      (Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta_f9;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta_f9 AS WITH t_1_Reach_MultBodyAggAux_f1_f9 AS (SELECT * FROM (
  
    SELECT
      Route.a AS a,
      Route.b AS b
    FROM
      synalog_home.synalog_home.Route AS Route
   UNION ALL
  
    SELECT
      Reach_sn_new_f9.a AS a,
      t_2_Route.b AS b
    FROM
      synalog_home.synalog_home.Reach_sn_new_f9 AS Reach_sn_new_f9, synalog_home.synalog_home.Route AS t_2_Route
    WHERE
      (t_2_Route.a = Reach_sn_new_f9.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step_f9 AS (SELECT
  Reach_MultBodyAggAux_f1_f9.a AS a,
  Reach_MultBodyAggAux_f1_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f1_f9 AS Reach_MultBodyAggAux_f1_f9
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step_f9.a AS synalog_v0,
      Reach_sn_back_step_f9.b AS synalog_v1
    FROM
      t_0_Reach_sn_back_step_f9 AS Reach_sn_back_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
    WHERE
      (Reach_sn_full_f9.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Reach_sn_full_f9.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Reach_sn_full_f9 SELECT * FROM synalog_home.synalog_home.Reach_sn_delta_f9;

SELECT
  Reach_sn_full_f9.b AS b
FROM
  synalog_home.synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
WHERE
  ('paris' = Reach_sn_full_f9.a) ORDER BY b;