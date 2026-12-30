-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  (SELECT CURRENT_TIMESTAMP() AS timestamp) AS Now
WHERE
  (CAST(ROUND(CAST(TRIM(SUBSTR(CAST(Now.timestamp AS STRING), 12, 2)) AS BIGNUMERIC)) AS INT64) >= 0) AND
  (CAST(ROUND(CAST(TRIM(SUBSTR(CAST(Now.timestamp AS STRING), 12, 2)) AS BIGNUMERIC)) AS INT64) <= 23);