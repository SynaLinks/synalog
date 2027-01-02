-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (null),
  (null),
  ("x")
AS UNUSED_TABLE_NAME(g))
SELECT
  COALESCE(V.g, "none") AS k,
  SUM(1) AS n
FROM
  t_0_V AS V
GROUP BY 1 ORDER BY k NULLS LAST;