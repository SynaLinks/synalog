-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ROUND((CAST(5 AS FLOAT64) / NULLIF(2, 0))) AS a,
  ROUND(- (CAST(5 AS FLOAT64) / NULLIF(2, 0))) AS b,
  ROUND((CAST(7 AS FLOAT64) / NULLIF(2, 0))) AS c;