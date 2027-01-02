-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_B AS (SELECT * FROM VALUES
  (1, CAST(ARRAY() AS ARRAY<STRING>)),
  (2, ARRAY("a", "b"))
AS UNUSED_TABLE_NAME(k, l))
SELECT
  B.k AS k,
  ARRAY_SIZE(B.l) AS n
FROM
  t_0_B AS B ORDER BY k NULLS LAST;