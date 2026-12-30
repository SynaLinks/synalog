-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_C AS (SELECT
  ARRAY_AGG(DISTINCT x_3 ORDER BY x_3) AS s
FROM
  UNNEST(SPLIT("a b a", " ")) as x_3)
SELECT
  ARRAY_LENGTH(C.s) AS n
FROM
  t_0_C AS C;