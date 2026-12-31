-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1.value AS "group"
FROM
  JSON_EACH(JSON_ARRAY('a', 'b')) as x_1 ORDER BY "group" NULLS LAST;