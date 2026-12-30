-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF((x_8.value) * (x_8.value)) = 'real' AND TYPEOF(x_8.value) = 'integer' AND TYPEOF(x_8.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_8.value) * (x_8.value) END) AS y
FROM
  JSON_EACH(JSON_ARRAY(1, 2)) as x_8 ORDER BY y NULLS LAST;