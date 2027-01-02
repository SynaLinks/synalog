-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  orders.id AS id
FROM
  orders
WHERE
  (orders.amount > 0.25E0) ORDER BY id NULLS LAST;