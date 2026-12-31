-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_9.value AS c,
  (IIF(x_9.value IS NULL OR JSON_ARRAY('red', 'blue', 'yellow') IS NULL, null, IN_LIST(x_9.value, JSON_ARRAY('red', 'blue', 'yellow')))) AS is_primary
FROM
  JSON_EACH(JSON_ARRAY('red', 'green', 'blue')) as x_9 ORDER BY c NULLS LAST;