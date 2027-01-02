-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3.value AS x
FROM
  JSON_EACH(JSON_ARRAY(1, 2, 3)) as x_3
WHERE
  NOT (IIF(x_3.value IS NULL OR JSON_ARRAY(2) IS NULL, null, IN_LIST(x_3.value, JSON_ARRAY(2)))) ORDER BY x NULLS LAST;