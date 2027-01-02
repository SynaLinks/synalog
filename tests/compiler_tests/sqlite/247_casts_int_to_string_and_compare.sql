-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SYNALOG_NUMBER_TEXT(x_3.value) AS s
FROM
  JSON_EACH(JSON_ARRAY(9, 10)) as x_3 ORDER BY s NULLS LAST;