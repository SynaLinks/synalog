-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_8.value AS col0,
  (CASE WHEN TYPEOF((x_8.value) + (1)) = 'real' AND TYPEOF(x_8.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_8.value) + (1) END) AS col1
FROM
  JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 5) select n from t) where n < 5)) as x_8 ORDER BY col0 NULLS LAST;