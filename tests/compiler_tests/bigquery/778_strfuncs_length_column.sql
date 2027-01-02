-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS w,
  LENGTH(x_3) AS n
FROM
  UNNEST(ARRAY["Apple", "kiwi", "Banana"]) as x_3 ORDER BY w NULLS LAST;