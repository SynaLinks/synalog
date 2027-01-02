-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (1, null),
  (2, 4)
AS UNUSED_TABLE_NAME(k, x))
SELECT
  V.k AS k,
  ((CAST(V.x AS DOUBLE) / NULLIF(2, 0)) IS NULL) AS n
FROM
  t_0_V AS V ORDER BY k NULLS LAST;