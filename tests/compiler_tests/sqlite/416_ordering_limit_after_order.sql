-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1.value AS x
FROM
  JSON_EACH(JSON_ARRAY(5, 2, 1, 4)) as x_1 ORDER BY x NULLS LAST LIMIT 2;