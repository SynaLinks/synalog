-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_5.value AS a,
  x_7.value AS b
FROM
  JSON_EACH(JSON_ARRAY('a', 'b')) as x_5, JSON_EACH(JSON_ARRAY('a', 'b')) as x_7
WHERE
  (x_5.value != x_7.value) ORDER BY a NULLS LAST, b NULLS LAST;