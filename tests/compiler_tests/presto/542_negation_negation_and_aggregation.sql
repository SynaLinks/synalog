-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(x_2) AS t
FROM
  UNNEST(TRANSFORM(ARRAY[1, 2, 3], synalog_e -> ROW(synalog_e))) as pushkin(x_2)
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    (SELECT 'singleton' as s) as unused_singleton
  WHERE
    (x_2 = 2)) IS NULL);