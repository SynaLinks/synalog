-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_WithNull AS (SELECT * FROM VALUES
  (null),
  (1)
AS UNUSED_TABLE_NAME(x))
SELECT
  SUM(1) AS n
FROM
  t_0_WithNull AS WithNull
WHERE
  (WithNull.x IS null)
HAVING COUNT(*) >= 0;