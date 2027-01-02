-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Sales AS (SELECT * FROM VALUES
  ("N", 10),
  ("N", 20),
  ("S", 30)
AS UNUSED_TABLE_NAME(region, amount))
SELECT
  (SELECT
  SUM(Sales.amount) AS synalog_value
FROM
  t_0_Sales AS Sales) AS total ORDER BY total NULLS LAST;