-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SYNALOG_INT64(SUBSTR(x_2.value, 9, 2)) AS day
FROM
  JSON_EACH(JSON_ARRAY('2024-01-31', '2024-02-01')) as x_2 ORDER BY day NULLS LAST;