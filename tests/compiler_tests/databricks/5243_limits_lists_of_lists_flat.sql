-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT * FROM VALUES
  (1, ARRAY(ARRAY(1, 2), ARRAY(3))),
  (2, ARRAY(ARRAY(3), ARRAY(1))),
  (3, ARRAY(ARRAY(7)))
AS UNUSED_TABLE_NAME(i, l))
SELECT
  t_0_L.i AS i,
  x_5 AS x
FROM
  t_1_L AS t_0_L, LATERAL (SELECT explode(t_0_L.l) AS x_4) AS pushkin, LATERAL (SELECT explode(x_4) AS x_5) AS pushkin ORDER BY i NULLS LAST, x NULLS LAST;