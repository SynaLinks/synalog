-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.C;
CREATE TABLE synalog_home.synalog_home.C AS WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      2 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  ARRAY_AGG(V.x) AS l
FROM
  t_0_V AS V
GROUP BY 1;

-- Interacting with table synalog_home.synalog_home.C

WITH t_3_G AS (SELECT * FROM (
  
    SELECT
      'a' AS g
   UNION ALL
  
    SELECT
      'b' AS g
  
) AS UNUSED_TABLE_NAME  ),
t_1_L AS (SELECT * FROM (
  
    SELECT
      C.g AS g,
      C.l AS l
    FROM
      synalog_home.synalog_home.C AS C
   UNION ALL
  
    SELECT
      synalog_computed.synalog_v0 AS g,
      CAST(ARRAY[] AS array(bigint)) AS l
    FROM
      (WITH synalog_read0 AS (
        SELECT
          t_2_G.g AS synalog_v0
        FROM
          t_3_G AS t_2_G
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_h0 AS synalog_h0
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.C AS t_4_C
        WHERE
          (t_4_C.g = synalog_outer.synalog_k0)
        GROUP BY synalog_outer.synalog_h0
      ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON))) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.g AS g,
  CARDINALITY(t_0_L.l) AS n
FROM
  t_1_L AS t_0_L ORDER BY g;