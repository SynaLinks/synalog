-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(CAST(ROUND(CAST(TRIM(x_2) AS BIGNUMERIC)) AS INT64)) AS t
FROM
  UNNEST(ARRAY["5", "10"]) as x_2;