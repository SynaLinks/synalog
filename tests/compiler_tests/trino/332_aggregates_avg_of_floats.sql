-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  AVG(CAST(x_2 AS DOUBLE)) AS a
FROM
  UNNEST(TRANSFORM(ARRAY[0.25E0, 0.75E0], synalog_e -> ROW(synalog_e))) as pushkin(x_2);