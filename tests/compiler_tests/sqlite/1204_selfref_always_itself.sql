-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3.value AS x
FROM
  JSON_EACH(JSON_ARRAY(0, 1, 2, 4)) as x_3
WHERE
  (x_3.value = (CASE WHEN TYPEOF(((2) * (x_3.value)) - (x_3.value)) = 'real' AND TYPEOF(x_3.value) = 'integer' AND TYPEOF(x_3.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((2) * (x_3.value)) - (x_3.value) END)) ORDER BY x NULLS LAST;