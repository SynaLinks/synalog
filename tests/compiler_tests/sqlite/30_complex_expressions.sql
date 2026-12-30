-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_8.value AS col0,
  CASE WHEN (x_8.value < 3) THEN (CASE WHEN TYPEOF((x_8.value) * (2)) = 'real' AND TYPEOF(x_8.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_8.value) * (2) END) WHEN (x_8.value < 6) THEN (CASE WHEN TYPEOF((x_8.value) + (10)) = 'real' AND TYPEOF(x_8.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_8.value) + (10) END) ELSE (CASE WHEN TYPEOF(((x_8.value) * (x_8.value)) - (20)) = 'real' AND TYPEOF(x_8.value) = 'integer' AND TYPEOF(x_8.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((x_8.value) * (x_8.value)) - (20) END) END AS col1
FROM
  JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 10) select n from t) where n < 10)) as x_8 ORDER BY col0 NULLS LAST;