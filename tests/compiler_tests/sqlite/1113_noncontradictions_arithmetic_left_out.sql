-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3.value AS x
FROM
  JSON_EACH(JSON_ARRAY(1, 2)) as x_3
WHERE
  ((CASE WHEN TYPEOF((x_3.value) + (1)) = 'real' AND TYPEOF(x_3.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_3.value) + (1) END) > x_3.value) ORDER BY x NULLS LAST;