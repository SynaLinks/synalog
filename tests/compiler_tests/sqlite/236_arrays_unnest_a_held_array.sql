-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_2.value AS x
FROM
  JSON_EACH(JSON_ARRAY(3, 1)) as x_2 ORDER BY x NULLS LAST;