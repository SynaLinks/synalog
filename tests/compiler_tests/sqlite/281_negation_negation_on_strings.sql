-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3.value AS s
FROM
  JSON_EACH(JSON_ARRAY('a', 'b')) as x_3
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_6.value)) AS synalog_value
  FROM
    JSON_EACH(JSON_ARRAY(0)) as x_6
  WHERE
    (x_3.value = 'a')) IS NULL);