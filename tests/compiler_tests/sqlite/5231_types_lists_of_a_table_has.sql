-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  baskets.id AS id
FROM
  baskets, JSON_EACH(baskets.items) as x_3
WHERE
  ('ink' = x_3.value) ORDER BY id NULLS LAST;