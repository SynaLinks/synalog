-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.V;
CREATE TABLE synalog_home.synalog_home.V AS WITH t_0_S AS (SELECT * FROM (
  
    SELECT
      'north' AS r,
      1 AS d,
      5 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      2 AS d,
      8 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      3 AS d,
      3 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      5 AS d,
      9 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      6 AS d,
      1 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      1 AS d,
      7 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      2 AS d,
      7 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      4 AS d,
      2 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      5 AS d,
      6 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      2 AS d,
      4 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      3 AS d,
      11 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      4 AS d,
      6 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      5 AS d,
      10 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      7 AS d,
      3 AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  S.d AS d,
  S.v AS v
FROM
  t_0_S AS S
WHERE
  (S.r = 'north');

-- Interacting with table synalog_home.synalog_home.V

DROP TABLE IF EXISTS synalog_home.synalog_home.Pos;
CREATE TABLE synalog_home.synalog_home.Pos AS WITH t_1_Before_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      t_2_V.d AS d,
      t_3_V.d AS e
    FROM
      synalog_home.synalog_home.V AS t_2_V, synalog_home.synalog_home.V AS t_3_V
    WHERE
      (t_3_V.v < t_2_V.v)
   UNION ALL
  
    SELECT
      t_4_V.d AS d,
      t_5_V.d AS e
    FROM
      synalog_home.synalog_home.V AS t_4_V, synalog_home.synalog_home.V AS t_5_V
    WHERE
      (t_5_V.d < t_4_V.d) AND
      (t_5_V.v = t_4_V.v)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Before AS (SELECT
  Before_MultBodyAggAux.d AS d,
  Before_MultBodyAggAux.e AS e
FROM
  t_1_Before_MultBodyAggAux AS Before_MultBodyAggAux
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS d,
  synalog_computed.synalog_v1 AS v,
  COALESCE(synalog_computed.synalog_c0, 0) AS pos
FROM
  (WITH synalog_read0 AS (
    SELECT
      V.d AS synalog_v0,
      V.v AS synalog_v1
    FROM
      synalog_home.synalog_home.V AS V
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      SUM(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, t_0_Before AS Before
    WHERE
      (Before.d = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed;

-- Interacting with table synalog_home.synalog_home.Pos

DROP TABLE IF EXISTS synalog_home.synalog_home.N;
CREATE TABLE synalog_home.synalog_home.N AS SELECT
  SUM(1) AS n
FROM
  synalog_home.synalog_home.V AS V;

-- Interacting with table synalog_home.synalog_home.N

WITH t_0_Mid AS (SELECT * FROM (
  
    SELECT
      t_1_Pos.v AS v
    FROM
      synalog_home.synalog_home.Pos AS t_1_Pos, synalog_home.synalog_home.N AS t_2_N
    WHERE
      (((((2) * (t_1_Pos.pos))) + (1)) = t_2_N.n)
   UNION ALL
  
    SELECT
      t_3_Pos.v AS v
    FROM
      synalog_home.synalog_home.Pos AS t_3_Pos, synalog_home.synalog_home.N AS t_4_N
    WHERE
      (((2) * (t_3_Pos.pos)) = t_4_N.n)
   UNION ALL
  
    SELECT
      t_5_Pos.v AS v
    FROM
      synalog_home.synalog_home.Pos AS t_5_Pos, synalog_home.synalog_home.N AS t_6_N
    WHERE
      (((((2) * (t_5_Pos.pos))) + (2)) = t_6_N.n)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  AVG(CAST(Mid.v AS DOUBLE)) AS m
FROM
  t_0_Mid AS Mid;