-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  AVG(x_2) AS a
FROM
  UNNEST(ARRAY[0.25, 0.75]) as x_2;