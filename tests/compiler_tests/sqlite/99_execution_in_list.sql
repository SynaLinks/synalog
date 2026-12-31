-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3.value AS x
FROM
  JSON_EACH(JSON_ARRAY(1, 2, 3, 4)) as x_3
WHERE
  (IIF(x_3.value IS NULL OR JSON_ARRAY(2, 4) IS NULL, null, IN_LIST(x_3.value, JSON_ARRAY(2, 4)))) ORDER BY x NULLS LAST;