-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_15.value AS x,
  (CASE WHEN TYPEOF((x_15.value) * (2)) = 'real' AND TYPEOF(x_15.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_15.value) * (2) END) AS doubled,
  (CASE WHEN TYPEOF((x_15.value) * (x_15.value)) = 'real' AND TYPEOF(x_15.value) = 'integer' AND TYPEOF(x_15.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_15.value) * (x_15.value) END) AS squared
FROM
  JSON_EACH(JSON_ARRAY(5, 6, 7)) as x_15 ORDER BY x NULLS LAST;