-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_6.value AS x
FROM
  JSON_EACH(JSON_ARRAY(1, 2, 3, 4)) as x_6
WHERE
  ((CASE WHEN TYPEOF((x_6.value) * (x_6.value)) = 'real' AND TYPEOF(x_6.value) = 'integer' AND TYPEOF(x_6.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_6.value) * (x_6.value) END) > 5) ORDER BY x NULLS LAST;