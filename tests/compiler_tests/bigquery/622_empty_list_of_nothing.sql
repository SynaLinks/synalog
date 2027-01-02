-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_C AS (SELECT
  ARRAY_AGG(x_3) AS l
FROM
  UNNEST(ARRAY[1]) as x_3
WHERE
  (x_3 > 5))
SELECT
  COALESCE(ARRAY_LENGTH(C.l), 0) AS n
FROM
  t_0_C AS C;