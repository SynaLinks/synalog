-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Prime AS (SELECT * FROM VALUES
  (2),
  (3),
  (5),
  (7)
AS UNUSED_TABLE_NAME(col0))
SELECT * FROM (
  
    SELECT
      "odd" AS test_name,
      synalog_computed.synalog_v0 AS x
    FROM
      (WITH synalog_read0 AS (
        SELECT
          x_5 AS synalog_v0
        FROM
          LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(10 AS BIGINT)), x -> x < 10)) AS x_5) AS pushkin
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_k0 AS synalog_k0
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(10 AS BIGINT)), x -> x < 10)) AS x_10) AS pushkin
        WHERE
          ((MOD(synalog_outer.synalog_k0, NULLIF(2, 0))) = 0) AND
          (synalog_outer.synalog_k0 = x_10)
        GROUP BY synalog_outer.synalog_k0
      ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
   UNION ALL
  
    SELECT
      "not_prime" AS test_name,
      synalog_computed.synalog_v0 AS x
    FROM
      (WITH synalog_read0 AS (
        SELECT
          x_5 AS synalog_v0
        FROM
          LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(10 AS BIGINT)), x -> x < 10)) AS x_5) AS pushkin
        WHERE
          (x_5 > 1)
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_k0 AS synalog_k0
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_0_Prime AS Prime
        WHERE
          (Prime.col0 = synalog_outer.synalog_k0)
        GROUP BY synalog_outer.synalog_k0
      ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
   UNION ALL
  
    SELECT
      "even_not_prime" AS test_name,
      synalog_computed.synalog_v0 AS x
    FROM
      (WITH synalog_read0 AS (
        SELECT
          x_7 AS synalog_v0
        FROM
          LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(10 AS BIGINT)), x -> x < 10)) AS x_7) AS pushkin
        WHERE
          ((MOD(x_7, NULLIF(2, 0))) = 0)
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_k0 AS synalog_k0
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_0_Prime AS Prime
        WHERE
          (Prime.col0 = synalog_outer.synalog_k0)
        GROUP BY synalog_outer.synalog_k0
      ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
  
) AS UNUSED_TABLE_NAME  ORDER BY test_name NULLS LAST, x NULLS LAST ;