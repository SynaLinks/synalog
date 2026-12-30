-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_11.value AS x,
  (CASE WHEN TYPEOF((x_11.value) * (x_11.value)) = 'real' AND TYPEOF(x_11.value) = 'integer' AND TYPEOF(x_11.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_11.value) * (x_11.value) END) AS sq
FROM
  JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 5) select n from t) where n < 5)) as x_11 ORDER BY x NULLS LAST;