-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Price AS (SELECT * FROM VALUES
  ("pen", 1),
  ("book", 9)
AS UNUSED_TABLE_NAME(item, p))
SELECT
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(Price.p IS NULL AS missing, Price.p AS value, Price.item IS NULL AS none, Price.item AS key, Price.item AS arg))), 0).arg AS item
FROM
  t_1_Price AS Price
HAVING COUNT(*) >= 0;