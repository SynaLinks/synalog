-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CAST(ROUND(CAST(TRIM(SUBSTR(x_2, 9, 2)) AS BIGNUMERIC)) AS INT64) AS day
FROM
  UNNEST(ARRAY["2024-01-31", "2024-02-01"]) as x_2 ORDER BY day NULLS LAST;