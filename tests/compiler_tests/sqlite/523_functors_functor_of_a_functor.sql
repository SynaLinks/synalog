-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF((2) * ((2) * (x_7.value))) = 'real' AND TYPEOF(x_7.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (2) * ((2) * (x_7.value)) END) AS y
FROM
  JSON_EACH(JSON_ARRAY(1, 2)) as x_7 ORDER BY y NULLS LAST;