-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS x
FROM
  UNNEST(GENERATE_ARRAY(0, 3 - 1)) as x_1 ORDER BY x NULLS LAST;