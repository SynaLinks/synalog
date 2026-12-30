-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  (SELECT CAST(current_timestamp AT TIME ZONE 'UTC' AS TIMESTAMP) AS timestamp) AS Now
WHERE
  (CAST(CAST(TRIM(SUBSTR(CAST(Now.timestamp AS VARCHAR), 12, 2)) AS DECIMAL(38,18)) AS BIGINT) >= 0) AND
  (CAST(CAST(TRIM(SUBSTR(CAST(Now.timestamp AS VARCHAR), 12, 2)) AS DECIMAL(38,18)) AS BIGINT) <= 23);