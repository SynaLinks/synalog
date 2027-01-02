-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3.value AS s
FROM
  JSON_EACH(JSON_ARRAY('a', 'A', 'a')) as x_3
GROUP BY x_3.value ORDER BY s NULLS LAST;