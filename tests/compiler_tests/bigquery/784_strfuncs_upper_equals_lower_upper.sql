-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  UNNEST(ARRAY["Apple", "kiwi", "Banana"]) as x_2
WHERE
  (UPPER(LOWER(x_2)) = UPPER(x_2));