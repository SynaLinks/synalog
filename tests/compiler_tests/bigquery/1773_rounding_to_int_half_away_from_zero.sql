-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CAST((CAST(5 AS FLOAT64) / NULLIF(2, 0)) AS INT64) AS a,
  CAST(- (CAST(5 AS FLOAT64) / NULLIF(2, 0)) AS INT64) AS b,
  CAST(3.7 AS INT64) AS c,
  CAST((CAST(9 AS FLOAT64) / NULLIF(4, 0)) AS INT64) AS d;