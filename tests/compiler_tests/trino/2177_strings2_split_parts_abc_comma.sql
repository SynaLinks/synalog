-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS part
FROM
  UNNEST(TRANSFORM(SPLIT('abc', ','), synalog_e -> ROW(synalog_e))) as pushkin(x_1)
GROUP BY 1;