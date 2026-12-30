-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS d,
  CAST(ROUND(CAST(TRIM(SUBSTR(x_3, 9, 2)) AS BIGNUMERIC)) AS INT64) AS p
FROM
  UNNEST(ARRAY["2024-03-09", "2023-11-30", "2024-01-15"]) as x_3 ORDER BY d NULLS LAST;