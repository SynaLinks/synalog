-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  LATERAL (SELECT explode(ARRAY(1, 2)) AS x_3) AS pushkin
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    LATERAL (SELECT explode(ARRAY(1, 2)) AS x_6) AS pushkin
  WHERE
    (2 = x_6)) IS NULL);