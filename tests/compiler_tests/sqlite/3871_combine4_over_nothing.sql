-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  SUM(MagicalEntangle(1, x_4.value)) AS synalog_value
FROM
  JSON_EACH(JSON_ARRAY(0)) as x_4
WHERE
  (1 > 5)) AS s,
  (SELECT
  MAX(MagicalEntangle(1, x_7.value)) AS synalog_value
FROM
  JSON_EACH(JSON_ARRAY(0)) as x_7
WHERE
  (1 > 5)) AS m;