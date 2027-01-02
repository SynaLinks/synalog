-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_C AS (SELECT * FROM (
  
    SELECT
      'ann' AS c
   UNION ALL
  
    SELECT
      'bob' AS c
   UNION ALL
  
    SELECT
      'cid' AS c
   UNION ALL
  
    SELECT
      'dee' AS c
  
) AS UNUSED_TABLE_NAME  ),
t_2_O AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS c,
      30 AS amt
   UNION ALL
  
    SELECT
      2 AS id,
      'ann' AS c,
      12 AS amt
   UNION ALL
  
    SELECT
      3 AS id,
      'bob' AS c,
      50 AS amt
   UNION ALL
  
    SELECT
      4 AS id,
      'cid' AS c,
      7 AS amt
   UNION ALL
  
    SELECT
      5 AS id,
      'cid' AS c,
      7 AS amt
   UNION ALL
  
    SELECT
      6 AS id,
      'cid' AS c,
      40 AS amt
   UNION ALL
  
    SELECT
      7 AS id,
      'bob' AS c,
      5 AS amt
  
) AS UNUSED_TABLE_NAME  )
SELECT
  synalog_computed.synalog_v0 AS c,
  synalog_computed.synalog_c0 AS t,
  synalog_computed.synalog_c1 AS n
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_0_C.c AS synalog_v0
    FROM
      t_1_C AS t_0_C
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0, synalog_s1.synalog_value AS synalog_c1
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      SUM(O.amt) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, t_2_O AS O
    WHERE
      (O.c = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON))
  LEFT JOIN (
    SELECT
      SUM(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, t_2_O AS t_3_O
    WHERE
      (t_3_O.c = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s1 ON synalog_s1.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON))) AS synalog_computed ORDER BY c;