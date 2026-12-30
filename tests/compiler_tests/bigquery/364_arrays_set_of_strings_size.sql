-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT
  ARRAY_AGG(DISTINCT x_3 ORDER BY x_3) AS l
FROM
  UNNEST(ARRAY["x", "y", "x"]) as x_3)
SELECT
  ARRAY_LENGTH(t_0_L.l) AS n
FROM
  t_1_L AS t_0_L;