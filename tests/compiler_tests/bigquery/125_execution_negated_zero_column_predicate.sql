-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  UNNEST(ARRAY[1, 2]) as x_3
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    UNNEST(ARRAY[1, 2]) as x_6
  WHERE
    (2 = x_6)) IS NULL);