-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  LATERAL (SELECT explode(ARRAY(1, 2, 3)) AS x_3) AS pushkin
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    LATERAL (SELECT explode(ARRAY(1, 2, 3)) AS x_8) AS pushkin
  WHERE
    ((MOD(x_3, NULLIF(2, 0))) = 0) AND
    (x_3 = x_8)) IS NULL) ORDER BY x NULLS LAST;