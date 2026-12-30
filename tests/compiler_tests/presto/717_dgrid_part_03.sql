-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS d,
  CAST(CAST(TRIM(SUBSTR(x_3, 9, 2)) AS DECIMAL(38,18)) AS BIGINT) AS p
FROM
  UNNEST(TRANSFORM(ARRAY['2024-03-09', '2023-11-30', '2024-01-15'], synalog_e -> ROW(synalog_e))) as pushkin(x_3) ORDER BY d;