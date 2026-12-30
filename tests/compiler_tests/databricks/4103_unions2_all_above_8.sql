-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_A AS (SELECT * FROM VALUES
  (1),
  (2),
  (3),
  (4),
  (5),
  (6)
AS UNUSED_TABLE_NAME(x)),
t_2_B AS (SELECT * FROM VALUES
  (4),
  (5),
  (6),
  (7),
  (8)
AS UNUSED_TABLE_NAME(x)),
t_3_C AS (SELECT * FROM VALUES
  (2),
  (7),
  (9)
AS UNUSED_TABLE_NAME(x)),
t_0_U AS (SELECT * FROM (
  
    SELECT
      A.x AS x
    FROM
      t_1_A AS A
    WHERE
      (A.x > 8)
   UNION ALL
  
    SELECT
      B.x AS x
    FROM
      t_2_B AS B
    WHERE
      (B.x > 8)
   UNION ALL
  
    SELECT
      C.x AS x
    FROM
      t_3_C AS C
    WHERE
      (C.x > 8)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  SUM(1) AS n
FROM
  t_0_U AS U
HAVING COUNT(*) >= 0;