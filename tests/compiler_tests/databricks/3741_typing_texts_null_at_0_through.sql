-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM VALUES
  (1, CAST(null AS ARRAY<STRING>)),
  (2, ARRAY("a")),
  (3, ARRAY("b", "c"))
AS UNUSED_TABLE_NAME(k, v))
SELECT
  t_0_V.k AS k,
  ARRAY_SIZE(t_0_V.v) AS r
FROM
  t_1_V AS t_0_V ORDER BY k NULLS LAST;