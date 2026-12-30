-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS m,
  CASE WHEN (x_3 = 2) THEN CASE WHEN ((((MOD(2024, NULLIF(4, 0))) = 0) AND ((MOD(2024, NULLIF(100, 0))) != 0)) OR ((MOD(2024, NULLIF(400, 0))) = 0)) THEN 29 ELSE 28 END ELSE (CASE WHEN ((x_3) - (1)) < 0 THEN NULL ELSE TRY_ELEMENT_AT(ARRAY(31, 0, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31), CAST(((x_3) - (1)) AS INT) + 1) END) END AS n
FROM
  LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(13 AS BIGINT)), x -> x < 13)) AS x_3) AS pushkin
WHERE
  (x_3 > 0) ORDER BY m NULLS LAST;