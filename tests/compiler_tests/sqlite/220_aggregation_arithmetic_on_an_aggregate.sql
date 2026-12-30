-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_T AS (SELECT
  SUM(x_4.value) AS t
FROM
  JSON_EACH(JSON_ARRAY(1, 2, 3)) as x_4)
SELECT
  (CASE WHEN TYPEOF((t_0_T.t) * (2)) = 'real' AND TYPEOF(t_0_T.t) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_0_T.t) * (2) END) AS d
FROM
  t_1_T AS t_0_T;