-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Event AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      '2025-12-30 23:15:00' AS "at",
      'login' AS kind,
      'ana' AS "user"
   UNION ALL
  
    SELECT
      2 AS id,
      '2026-01-02 08:05:30' AS "at",
      'buy' AS kind,
      'ana' AS "user"
   UNION ALL
  
    SELECT
      3 AS id,
      '2026-01-15 12:00:00' AS "at",
      'login' AS kind,
      'ben' AS "user"
   UNION ALL
  
    SELECT
      4 AS id,
      '2026-02-01 00:00:01' AS "at",
      'buy' AS kind,
      'ben' AS "user"
   UNION ALL
  
    SELECT
      5 AS id,
      '2026-02-14 18:45:10' AS "at",
      'buy' AS kind,
      'ana' AS "user"
   UNION ALL
  
    SELECT
      6 AS id,
      '2026-02-28 23:59:59' AS "at",
      'login' AS kind,
      'cy' AS "user"
   UNION ALL
  
    SELECT
      7 AS id,
      '2026-03-01 06:30:00' AS "at",
      'buy' AS kind,
      'cy' AS "user"
   UNION ALL
  
    SELECT
      8 AS id,
      '2026-03-15 14:20:00' AS "at",
      'refund' AS kind,
      'ana' AS "user"
   UNION ALL
  
    SELECT
      9 AS id,
      '2026-03-31 09:00:00' AS "at",
      'login' AS kind,
      'ben' AS "user"
   UNION ALL
  
    SELECT
      10 AS id,
      '2026-04-01 10:10:10' AS "at",
      'buy' AS kind,
      'ben' AS "user"
  
) AS UNUSED_TABLE_NAME  ),
t_2_Price AS (SELECT * FROM (
  
    SELECT
      'ana' AS "user",
      '2026-01' AS month,
      10 AS amount
   UNION ALL
  
    SELECT
      'ana' AS "user",
      '2026-02' AS month,
      12 AS amount
   UNION ALL
  
    SELECT
      'ben' AS "user",
      '2026-01' AS month,
      7 AS amount
   UNION ALL
  
    SELECT
      'ben' AS "user",
      '2026-02' AS month,
      9 AS amount
   UNION ALL
  
    SELECT
      'ben' AS "user",
      '2026-04' AS month,
      8 AS amount
   UNION ALL
  
    SELECT
      'cy' AS "user",
      '2026-03' AS month,
      20 AS amount
  
) AS UNUSED_TABLE_NAME  ),
t_1_Priced AS (SELECT
  Price."user" AS "user",
  Price.month AS month
FROM
  t_2_Price AS Price
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Event.id AS synalog_v0,
      Event."at" AS synalog_v1,
      Event."user" AS synalog_v2
    FROM
      t_0_Event AS Event
    WHERE
      (Event.kind = 'buy')
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_read0.synalog_v2 AS synalog_v2, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h1 AS synalog_h1,
      synalog_outer.synalog_h2 AS synalog_h2
    FROM
      (SELECT DISTINCT synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1, synalog_v2 AS synalog_k2, JSON_FORMAT(CAST(ARRAY[synalog_v2] AS JSON)) AS synalog_h2 FROM synalog_read0) AS synalog_outer, t_1_Priced AS Priced
    WHERE
      (Priced."user" = synalog_outer.synalog_k2) AND
      (Priced.month = SUBSTR(synalog_outer.synalog_k1, 1, 7))
    GROUP BY synalog_outer.synalog_h1, synalog_outer.synalog_h2
  ) AS synalog_s0 ON synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON)) AND synalog_s0.synalog_h2 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v2] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL);