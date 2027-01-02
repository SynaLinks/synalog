-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_3_A AS (SELECT * FROM (
  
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
t_4_B AS (SELECT * FROM (
  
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
t_2_All_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      A.x AS x
    FROM
      t_3_A AS A
   UNION ALL
  
    SELECT
      B.x AS x
    FROM
      t_4_B AS B
  
) AS UNUSED_TABLE_NAME  ),
t_1_All AS (SELECT
  All_MultBodyAggAux.x AS x
FROM
  t_2_All_MultBodyAggAux AS All_MultBodyAggAux
GROUP BY 1),
t_5_Pick AS (SELECT * FROM (
  
    SELECT
      5 AS x
    FROM
      t_3_A AS t_6_A
    WHERE
      (t_6_A.x = 5)
   UNION ALL
  
    SELECT
      5 AS x
    FROM
      t_4_B AS t_7_B
    WHERE
      (t_7_B.x = 5)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_0_All.x AS synalog_v0
    FROM
      t_1_All AS t_0_All
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, t_5_Pick AS Pick
    WHERE
      (Pick.x = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL) ORDER BY x;