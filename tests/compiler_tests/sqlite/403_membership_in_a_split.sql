-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1.value AS p
FROM
  JSON_EACH(SPLIT('c,a,b', ',')) as x_1 ORDER BY p NULLS LAST;