-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_0_R_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS x,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (CASE WHEN TYPEOF((x_12.value) + (1)) = 'real' AND TYPEOF(x_12.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_12.value) + (1) END) AS x,
  (CASE WHEN TYPEOF((t_1_R_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_1_R_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_R_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_R_RecursiveCte AS t_1_R_RecursiveCte, JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 10) select n from t) where n < 10)) as x_12
WHERE
  (t_1_R_RecursiveCte.synalog_step < 25) AND
  (t_1_R_RecursiveCte.x = x_12.value))
SELECT
  R_RecursiveCte.x AS x
FROM
  t_0_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.x ORDER BY x NULLS LAST;