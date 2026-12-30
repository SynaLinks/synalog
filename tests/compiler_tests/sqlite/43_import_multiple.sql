-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_11.value AS x,
  (CASE WHEN TYPEOF((x_11.value) * (2)) = 'real' AND TYPEOF(x_11.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_11.value) * (2) END) AS doubled
FROM
  JSON_EACH(JSON_ARRAY(1, 2, 3, 4, 5)) as x_11
WHERE
  (x_11.value > 0) ORDER BY x NULLS LAST;