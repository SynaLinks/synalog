-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  ("9"),
  ("10")
AS UNUSED_TABLE_NAME(w))
SELECT
  MIN(V.w) AS lo,
  MAX(V.w) AS hi
FROM
  t_0_V AS V
HAVING COUNT(*) >= 0;