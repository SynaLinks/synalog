-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  (SELECT to_utc_timestamp(current_timestamp(), current_timezone()) AS timestamp) AS Now
WHERE
  (CAST(ROUND(CAST(SUBSTR(CAST(Now.timestamp AS STRING), 12, 2) AS DECIMAL(38,18))) AS BIGINT) >= 0) AND
  (CAST(ROUND(CAST(SUBSTR(CAST(Now.timestamp AS STRING), 12, 2) AS DECIMAL(38,18))) AS BIGINT) <= 23)
HAVING COUNT(*) >= 0;