-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_A AS (SELECT * FROM VALUES
  (1),
  (1)
AS UNUSED_TABLE_NAME(k)),
t_2_B AS (SELECT * FROM VALUES
  (1),
  (1)
AS UNUSED_TABLE_NAME(k)),
t_0_J AS (SELECT
  A.k AS k
FROM
  t_1_A AS A, t_2_B AS B
WHERE
  (B.k = A.k)
GROUP BY 1)
SELECT
  SUM(1) AS n
FROM
  t_0_J AS J
HAVING COUNT(*) >= 0;