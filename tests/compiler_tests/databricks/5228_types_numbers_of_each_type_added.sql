-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(orders.amount) AS amount,
  SUM(orders.weight) AS weight,
  SUM(orders.id) AS ids
FROM
  orders
HAVING COUNT(*) >= 0;