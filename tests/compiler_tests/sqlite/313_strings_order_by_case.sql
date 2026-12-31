-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1.value AS w
FROM
  JSON_EACH(JSON_ARRAY('b', 'A', 'a', 'B')) as x_1 ORDER BY w NULLS LAST;