-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.L;
CREATE TABLE synalog_home.synalog_home.L AS WITH t_1_A AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      2 AS x
   UNION ALL
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      4 AS x
   UNION ALL
  
    SELECT
      5 AS x
   UNION ALL
  
    SELECT
      6 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_2_B AS (SELECT * FROM (
  
    SELECT
      4 AS x
   UNION ALL
  
    SELECT
      5 AS x
   UNION ALL
  
    SELECT
      6 AS x
   UNION ALL
  
    SELECT
      7 AS x
   UNION ALL
  
    SELECT
      8 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_L_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      'a' AS src,
      A.x AS l
    FROM
      t_1_A AS A
    WHERE
      (A.x <= 3)
   UNION ALL
  
    SELECT
      'b' AS src,
      B.x AS l
    FROM
      t_2_B AS B
    WHERE
      (B.x <= 3)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  L_MultBodyAggAux.src AS src,
  ARRAY_AGG(L_MultBodyAggAux.l) AS l
FROM
  t_0_L_MultBodyAggAux AS L_MultBodyAggAux
GROUP BY 1;

-- Interacting with table synalog_home.synalog_home.L

WITH t_3_M AS (SELECT * FROM (
  
    SELECT
      'a' AS src,
      CAST(ARRAY[] AS array(double)) AS l
   UNION ALL
  
    SELECT
      'b' AS src,
      CAST(ARRAY[] AS array(double)) AS l
  
) AS UNUSED_TABLE_NAME  ),
t_1_All AS (SELECT * FROM (
  
    SELECT
      t_2_L.src AS src,
      t_2_L.l AS l
    FROM
      synalog_home.synalog_home.L AS t_2_L
   UNION ALL
  
    SELECT
      synalog_computed.synalog_v1 AS src,
      synalog_computed.synalog_v0 AS l
    FROM
      (WITH synalog_read0 AS (
        SELECT
          M.l AS synalog_v0,
          M.src AS synalog_v1
        FROM
          t_3_M AS M
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_h1 AS synalog_h1
        FROM
          (SELECT DISTINCT synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.L AS t_4_L
        WHERE
          (t_4_L.src = synalog_outer.synalog_k1)
        GROUP BY synalog_outer.synalog_h1
      ) AS synalog_s0 ON synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_All.src AS src,
  CARDINALITY(t_0_All.l) AS n
FROM
  t_1_All AS t_0_All ORDER BY src;