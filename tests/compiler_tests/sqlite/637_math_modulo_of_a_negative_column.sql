-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3.value AS x,
  ((x_3.value) % (3)) AS r
FROM
  JSON_EACH(JSON_ARRAY(-7, 7)) as x_3 ORDER BY x NULLS LAST;