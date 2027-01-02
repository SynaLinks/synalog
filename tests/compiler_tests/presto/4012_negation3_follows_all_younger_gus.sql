-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_U AS (SELECT * FROM (
  
    SELECT
      'ann' AS u,
      31 AS age
   UNION ALL
  
    SELECT
      'bob' AS u,
      25 AS age
   UNION ALL
  
    SELECT
      'cid' AS u,
      40 AS age
   UNION ALL
  
    SELECT
      'dee' AS u,
      19 AS age
   UNION ALL
  
    SELECT
      'eve' AS u,
      52 AS age
   UNION ALL
  
    SELECT
      'fay' AS u,
      28 AS age
   UNION ALL
  
    SELECT
      'gus' AS u,
      35 AS age
  
) AS UNUSED_TABLE_NAME  ),
t_3_F AS (SELECT * FROM (
  
    SELECT
      'ann' AS a,
      'bob' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'cid' AS b
   UNION ALL
  
    SELECT
      'cid' AS a,
      'dee' AS b
   UNION ALL
  
    SELECT
      'dee' AS a,
      'cid' AS b
   UNION ALL
  
    SELECT
      'eve' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'fay' AS a,
      'fay' AS b
   UNION ALL
  
    SELECT
      'ann' AS a,
      'cid' AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  1 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_0_U.age AS synalog_v0
    FROM
      t_1_U AS t_0_U
    WHERE
      (t_0_U.u = 'gus')
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_computed.synalog_v0 AS synalog_h0
    FROM
      (WITH synalog_read1 AS (
        SELECT
          synalog_outer.synalog_h0 AS synalog_v0,
          t_2_U.u AS synalog_v1
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, t_1_U AS t_2_U
        WHERE
          (t_2_U.age < synalog_outer.synalog_k0)
      )
      SELECT synalog_read1.synalog_v0 AS synalog_v0, synalog_read1.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read1
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_h1 AS synalog_h1
        FROM
          (SELECT DISTINCT synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read1) AS synalog_outer, t_3_F AS F
        WHERE
          (F.a = 'gus') AND
          (F.b = synalog_outer.synalog_k1)
        GROUP BY synalog_outer.synalog_h1
      ) AS synalog_s0 ON synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read1.synalog_v1] AS JSON))) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
    GROUP BY synalog_computed.synalog_v0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL);