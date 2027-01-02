-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  SUM(MagicalEntangle(x_4.value, x_5.value)) AS synalog_value
FROM
  JSON_EACH(JSON_ARRAY(1, 2, 3)) as x_4, JSON_EACH(JSON_ARRAY(0)) as x_5) AS total,
  'x' AS t;