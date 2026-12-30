-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  (SELECT CAST(CURRENT_DATE() AS STRING) AS date) AS Today
WHERE
  (CAST(ROUND(CAST(TRIM(SUBSTR(Today.date, 1, 4)) AS BIGNUMERIC)) AS INT64) > 2025);