-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_2.value AS x,
  (CASE WHEN TYPEOF((x_2.value) * (2)) = 'real' AND TYPEOF(x_2.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_2.value) * (2) END) AS y
FROM
  JSON_EACH(JSON_ARRAY(1, 2)) as x_2 ORDER BY x NULLS LAST;