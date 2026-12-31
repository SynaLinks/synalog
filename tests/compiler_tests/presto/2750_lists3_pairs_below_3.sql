-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS c
FROM
  UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 3), x -> x < 3), synalog_e -> ROW(synalog_e))) as pushkin(x_0), UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 3), x -> x < 3), synalog_e -> ROW(synalog_e))) as pushkin(x_1)
WHERE
  (x_0 < x_1);