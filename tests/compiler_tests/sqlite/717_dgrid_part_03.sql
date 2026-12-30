-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3.value AS d,
  SYNALOG_INT64(SUBSTR(x_3.value, 9, 2)) AS p
FROM
  JSON_EACH(JSON_ARRAY('2024-03-09', '2023-11-30', '2024-01-15')) as x_3 ORDER BY d NULLS LAST;