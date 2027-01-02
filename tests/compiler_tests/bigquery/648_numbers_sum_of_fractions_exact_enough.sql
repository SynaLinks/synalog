-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(x_2) AS t
FROM
  UNNEST(ARRAY[0.25, 0.25, 0.5]) as x_2;