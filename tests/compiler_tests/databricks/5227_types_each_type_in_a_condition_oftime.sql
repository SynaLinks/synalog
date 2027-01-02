-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  orders.id AS id
FROM
  orders
WHERE
  (CAST(orders.placed AS STRING) >= "2024-01-02") ORDER BY id NULLS LAST;