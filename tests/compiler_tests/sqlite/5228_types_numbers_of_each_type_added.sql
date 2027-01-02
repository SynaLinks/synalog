-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(CAST(orders.amount AS REAL)) AS amount,
  SUM(orders.weight) AS weight,
  SUM(orders.id) AS ids
FROM
  orders;