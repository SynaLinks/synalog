-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  (SELECT CAST(CAST(current_timestamp AT TIME ZONE 'UTC' AS DATE) AS VARCHAR) AS date) AS Today
WHERE
  (CAST(CAST(TRIM(SUBSTR(Today.date, 1, 4)) AS DECIMAL(38,18)) AS BIGINT) > 2025);