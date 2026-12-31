-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3.value AS x
FROM
  JSON_EACH(JSON_ARRAY(0, 1)) as x_3
WHERE
  (JSON_OBJECT('a', x_3.value) COLLATE SYNALOG_JSON = JSON_OBJECT('a', x_3.value)) ORDER BY x NULLS LAST;