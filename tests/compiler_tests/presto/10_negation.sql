-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Even;
CREATE TABLE synalog_home.synalog_home.Even AS SELECT
  x_3 AS col0
FROM
  UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 10), x -> x < 10), synalog_e -> ROW(synalog_e))) as pushkin(x_3)
WHERE
  ((MOD(x_3, NULLIF(2, 0))) = 0);

-- Interacting with table synalog_home.synalog_home.Even

WITH t_0_Prime AS (SELECT * FROM (
  
    SELECT
      2 AS col0
   UNION ALL
  
    SELECT
      3 AS col0
   UNION ALL
  
    SELECT
      5 AS col0
   UNION ALL
  
    SELECT
      7 AS col0
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
  
    SELECT
      'odd' AS test_name,
      synalog_computed.synalog_v0 AS x
    FROM
      (WITH synalog_read0 AS (
        SELECT
          x_5 AS synalog_v0
        FROM
          UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 10), x -> x < 10), synalog_e -> ROW(synalog_e))) as pushkin(x_5)
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_h0 AS synalog_h0
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Even AS Even
        WHERE
          (Even.col0 = synalog_outer.synalog_k0)
        GROUP BY synalog_outer.synalog_h0
      ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
   UNION ALL
  
    SELECT
      'not_prime' AS test_name,
      synalog_computed.synalog_v0 AS x
    FROM
      (WITH synalog_read0 AS (
        SELECT
          x_5 AS synalog_v0
        FROM
          UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 10), x -> x < 10), synalog_e -> ROW(synalog_e))) as pushkin(x_5)
        WHERE
          (x_5 > 1)
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_h0 AS synalog_h0
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, t_0_Prime AS Prime
        WHERE
          (Prime.col0 = synalog_outer.synalog_k0)
        GROUP BY synalog_outer.synalog_h0
      ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
   UNION ALL
  
    SELECT
      'even_not_prime' AS test_name,
      synalog_computed.synalog_v0 AS x
    FROM
      (WITH synalog_read0 AS (
        SELECT
          Even.col0 AS synalog_v0
        FROM
          synalog_home.synalog_home.Even AS Even
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_h0 AS synalog_h0
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, t_0_Prime AS Prime
        WHERE
          (Prime.col0 = synalog_outer.synalog_k0)
        GROUP BY synalog_outer.synalog_h0
      ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
  
) AS UNUSED_TABLE_NAME  ORDER BY test_name, x ;