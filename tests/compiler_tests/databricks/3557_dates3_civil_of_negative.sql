-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_8.y AS y,
  x_8.m AS m,
  x_8.d AS d
FROM
  LATERAL (SELECT explode(ARRAY(((((-1) + (719468))) - ((((((((-1) + (719468))) - (CASE WHEN (((-1) + (719468)) >= 0) THEN 0 ELSE 146096 END))) DIV NULLIF(146097, 0)) * (146097)))))) AS x_4) AS pushkin, LATERAL (SELECT explode(ARRAY((((((x_4) - ((x_4) DIV NULLIF(1460, 0)))) + ((((x_4) DIV NULLIF(36524, 0)) - ((x_4) DIV NULLIF(146096, 0)))))) DIV NULLIF(365, 0))) AS x_5) AS pushkin, LATERAL (SELECT explode(ARRAY(((x_4) - (((((365) * (x_5))) + ((((x_5) DIV NULLIF(4, 0)) - ((x_5) DIV NULLIF(100, 0))))))))) AS x_6) AS pushkin, LATERAL (SELECT explode(ARRAY((((((((5) * (x_6))) + (2))) DIV NULLIF(153, 0)) + (CASE WHEN ((((((5) * (x_6))) + (2))) DIV NULLIF(153, 0) < 10) THEN 3 ELSE -9 END)))) AS x_7) AS pushkin, LATERAL (SELECT explode(ARRAY(STRUCT(((((x_6) - ((((((153) * ((((((5) * (x_6))) + (2))) DIV NULLIF(153, 0)))) + (2))) DIV NULLIF(5, 0)))) + (1)) AS d, x_7 AS m, ((((x_5) + ((((((((-1) + (719468))) - (CASE WHEN (((-1) + (719468)) >= 0) THEN 0 ELSE 146096 END))) DIV NULLIF(146097, 0)) * (400))))) + (CASE WHEN (x_7 <= 2) THEN 1 ELSE 0 END)) AS y))) AS x_8) AS pushkin;