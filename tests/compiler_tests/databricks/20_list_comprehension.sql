-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Squares AS (SELECT
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(ARRAY_SORT(COLLECT_LIST(STRUCT(x_8 IS NULL AS missing, x_8 AS arg, ((x_8) * (x_8)) AS value))), s -> s.value) END) AS synalog_value
FROM
  LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(5 AS BIGINT)), x -> x < 5)) AS x_8) AS pushkin
HAVING COUNT(*) >= 0),
t_4_EvenSquares AS (SELECT
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(ARRAY_SORT(COLLECT_LIST(STRUCT(x_19 IS NULL AS missing, x_19 AS arg, ((x_19) * (x_19)) AS value))), s -> s.value) END) AS synalog_value
FROM
  LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(10 AS BIGINT)), x -> x < 10)) AS x_19) AS pushkin
WHERE
  ((MOD(x_19, NULLIF(2, 0))) = 0)
HAVING COUNT(*) >= 0)
SELECT
  t_0_Squares.synalog_value AS squares,
  EvenSquares.synalog_value AS even_squares
FROM
  t_1_Squares AS t_0_Squares, t_4_EvenSquares AS EvenSquares;