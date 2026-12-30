-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_15.value AS x,
  (CASE WHEN TYPEOF((x_15.value) + (5)) = 'real' AND TYPEOF(x_15.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_15.value) + (5) END) AS plus,
  (CASE WHEN TYPEOF((x_15.value) - (3)) = 'real' AND TYPEOF(x_15.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_15.value) - (3) END) AS sub,
  (CASE WHEN TYPEOF((x_15.value) * (2)) = 'real' AND TYPEOF(x_15.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_15.value) * (2) END) AS mul
FROM
  JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 10) select n from t) where n < 10)) as x_15
WHERE
  (x_15.value > 0) ORDER BY x NULLS LAST;