-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_5.value AS a,
  x_7.value AS b,
  ABS((CASE WHEN TYPEOF((x_5.value) - (x_7.value)) = 'real' AND TYPEOF(x_5.value) = 'integer' AND TYPEOF(x_7.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_5.value) - (x_7.value) END)) AS d
FROM
  JSON_EACH(JSON_ARRAY(1, 4)) as x_5, JSON_EACH(JSON_ARRAY(1, 4)) as x_7
WHERE
  (x_5.value != x_7.value) ORDER BY a NULLS LAST;