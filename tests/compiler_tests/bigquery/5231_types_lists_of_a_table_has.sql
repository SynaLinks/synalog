-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  baskets.id AS id
FROM
  baskets, UNNEST(baskets.items) as x_3
WHERE
  ("ink" = x_3) ORDER BY id NULLS LAST;