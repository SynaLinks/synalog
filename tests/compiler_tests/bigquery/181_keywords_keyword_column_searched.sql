-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS `group`
FROM
  UNNEST(ARRAY["a", "b"]) as x_1 ORDER BY `group` NULLS LAST;