-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  STRUCT(x_1 AS n).n AS n
FROM
  UNNEST(ARRAY[10, 9]) as x_1 ORDER BY n NULLS LAST;