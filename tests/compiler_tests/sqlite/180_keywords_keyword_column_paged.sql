-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1.value AS "order"
FROM
  JSON_EACH(JSON_ARRAY(2, 3, 1, 4)) as x_1 ORDER BY "order" NULLS LAST;