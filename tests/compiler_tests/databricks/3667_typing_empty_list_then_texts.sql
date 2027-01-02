-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (1, CAST(ARRAY() AS ARRAY<STRING>)),
  (2, ARRAY("a", "b"))
AS UNUSED_TABLE_NAME(k, l))
SELECT
  V.k AS k,
  ARRAY_SIZE(V.l) AS n
FROM
  t_0_V AS V ORDER BY k NULLS LAST;