-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (null),
  (1),
  (null)
AS UNUSED_TABLE_NAME(x))
SELECT
  SUM(CASE WHEN (V.x IS NULL) THEN 1 ELSE 0 END) AS n
FROM
  t_0_V AS V
HAVING COUNT(*) >= 0;