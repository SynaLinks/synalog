-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Squares AS (SELECT
  ArgMin((CASE WHEN TYPEOF((x_8.value) * (x_8.value)) = 'real' AND TYPEOF(x_8.value) = 'integer' AND TYPEOF(x_8.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_8.value) * (x_8.value) END), x_8.value, null) AS synalog_value
FROM
  JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 5) select n from t) where n < 5)) as x_8),
t_4_EvenSquares AS (SELECT
  ArgMin((CASE WHEN TYPEOF((x_26.value) * (x_26.value)) = 'real' AND TYPEOF(x_26.value) = 'integer' AND TYPEOF(x_26.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_26.value) * (x_26.value) END), x_26.value, null) AS synalog_value
FROM
  JSON_EACH((select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < 10) select n from t) where n < 10)) as x_26
WHERE
  ((((x_26.value) - (2) * CAST((x_26.value) / NULLIF(2, 0) AS INTEGER))) = 0))
SELECT
  t_0_Squares.synalog_value AS squares,
  EvenSquares.synalog_value AS even_squares
FROM
  t_1_Squares AS t_0_Squares, t_4_EvenSquares AS EvenSquares;