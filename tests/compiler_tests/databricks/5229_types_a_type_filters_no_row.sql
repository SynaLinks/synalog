-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  orders.id AS id,
  orders.weight AS weight,
  orders.paid AS paid
FROM
  orders ORDER BY id NULLS LAST;