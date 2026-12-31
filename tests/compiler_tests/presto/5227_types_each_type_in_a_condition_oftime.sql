-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Orders;
CREATE TABLE synalog_home.synalog_home.Orders AS SELECT
  orders.id AS id,
  orders.amount AS amount,
  orders.weight AS weight,
  orders.name AS name,
  orders.paid AS paid,
  orders.placed AS placed
FROM
  orders;

-- Interacting with table synalog_home.synalog_home.Orders

SELECT
  Orders.id AS id
FROM
  synalog_home.synalog_home.Orders AS Orders
WHERE
  (CAST(Orders.placed AS VARCHAR) >= '2024-01-02') ORDER BY id;