-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  SUM(MagicalEntangle(x_6.value, x_4.value)) AS synalog_value
FROM
  JSON_EACH(JSON_ARRAY(0)) as x_4, JSON_EACH(JSON_ARRAY(1, 2, 3)) as x_6
WHERE
  (x_6.value > 1)) AS t;