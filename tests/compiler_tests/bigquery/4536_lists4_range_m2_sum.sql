-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(x_0) AS s
FROM
  UNNEST(GENERATE_ARRAY(0, -2 - 1)) as x_0;