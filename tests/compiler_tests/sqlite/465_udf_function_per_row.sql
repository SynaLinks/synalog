-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_7.value AS x,
  (CASE WHEN TYPEOF(((2) * (x_7.value)) + (1)) = 'real' AND TYPEOF(x_7.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((2) * (x_7.value)) + (1) END) AS y
FROM
  JSON_EACH(JSON_ARRAY(1, 2, 3)) as x_7 ORDER BY x NULLS LAST;