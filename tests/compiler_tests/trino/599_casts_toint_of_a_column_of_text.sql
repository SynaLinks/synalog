-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(CAST(CAST(TRIM(x_2) AS DECIMAL(38,18)) AS BIGINT)) AS t
FROM
  UNNEST(TRANSFORM(ARRAY['5', '10'], synalog_e -> ROW(synalog_e))) as pushkin(x_2);