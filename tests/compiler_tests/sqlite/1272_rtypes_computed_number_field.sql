-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF((2) * (x_1.value)) = 'real' AND TYPEOF(x_1.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (2) * (x_1.value) END) AS n
FROM
  JSON_EACH(JSON_ARRAY(100, 9, 10)) as x_1 ORDER BY n NULLS LAST;