-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  AVG(CAST(x_2 AS DOUBLE)) AS v
FROM
  UNNEST(TRANSFORM(ARRAY[4, 1, 7, 1], synalog_e -> ROW(synalog_e))) as pushkin(x_2);