-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3.value AS w,
  SUBSTR(x_3.value, (CASE WHEN TYPEOF((LENGTH(x_3.value)) - (1)) = 'real' AND TYPEOF(LENGTH(x_3.value)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (LENGTH(x_3.value)) - (1) END), 2) AS l
FROM
  JSON_EACH(JSON_ARRAY('Apple', 'kiwi', 'Banana')) as x_3 ORDER BY w NULLS LAST;