-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  baskets.id AS id,
  x_4.value AS item
FROM
  baskets, JSON_EACH(baskets.items) as x_4 ORDER BY id NULLS LAST, item NULLS LAST;