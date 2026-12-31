-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  JSON_EXTRACT(JSON_OBJECT('n', x_1.value), "$.n") AS n
FROM
  JSON_EACH(JSON_ARRAY(10, 9)) as x_1 ORDER BY n NULLS LAST;