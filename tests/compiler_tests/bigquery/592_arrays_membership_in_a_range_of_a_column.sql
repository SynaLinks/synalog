-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  2 AS n,
  x_3 AS i
FROM
  UNNEST(GENERATE_ARRAY(0, 2 - 1)) as x_3 ORDER BY i NULLS LAST;