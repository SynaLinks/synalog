-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  ("a", "2024-01-01"),
  ("a", "2024-05-01"),
  ("b", "2023-01-01")
AS UNUSED_TABLE_NAME(g, d))
SELECT
  V.g AS g,
  MAX(V.d) AS d
FROM
  t_0_V AS V
GROUP BY 1 ORDER BY g NULLS LAST;