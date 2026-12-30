-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  (SELECT CAST(to_date(to_utc_timestamp(current_timestamp(), current_timezone())) AS STRING) AS date) AS Today
WHERE
  (CAST(ROUND(CAST(SUBSTR(Today.date, 1, 4) AS DECIMAL(38,18))) AS BIGINT) > 2025)
HAVING COUNT(*) >= 0;