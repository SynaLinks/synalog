-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_K AS (SELECT * FROM VALUES
  (1),
  (2),
  (3)
AS UNUSED_TABLE_NAME(k)),
t_3_V AS (SELECT * FROM VALUES
  (1, ARRAY("a")),
  (2, ARRAY("b", "c")),
  (3, CAST(null AS ARRAY<STRING>))
AS UNUSED_TABLE_NAME(k, v))
SELECT
  t_0_K.k AS k,
  ARRAY_SIZE(t_1_V.v) AS r
FROM
  t_2_K AS t_0_K, t_3_V AS t_1_V
WHERE
  (t_1_V.k = t_0_K.k) ORDER BY k NULLS LAST;