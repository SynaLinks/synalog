-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (1, 5, "a"),
  (2, -3, null),
  (3, 0, "c"),
  (4, null, "d"),
  (5, 12, null),
  (6, 7, "f")
AS UNUSED_TABLE_NAME(k, x, s))
SELECT
  SUM(CASE WHEN (CASE WHEN (V.x < 12) THEN null ELSE V.x END IS null) THEN 0 ELSE 1 END) AS n
FROM
  t_0_V AS V
HAVING COUNT(*) >= 0;