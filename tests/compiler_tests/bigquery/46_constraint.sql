-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_BigNumbers AS (SELECT
  x_5 AS x
FROM
  UNNEST(GENERATE_ARRAY(0, 10 - 1)) as x_5
WHERE
  (x_5 > 5))
SELECT
  BigNumbers.x AS x
FROM
  t_0_BigNumbers AS BigNumbers ORDER BY x NULLS LAST;