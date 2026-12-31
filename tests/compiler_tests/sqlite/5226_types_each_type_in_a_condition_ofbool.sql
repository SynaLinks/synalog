-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  orders.id AS id
FROM
  orders
WHERE
  orders.paid ORDER BY id NULLS LAST;