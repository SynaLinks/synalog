-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  (SELECT CURRENT_TIMESTAMP() AS timestamp) AS Now, (SELECT CAST(CURRENT_DATE() AS STRING) AS date) AS Today
WHERE
  (SUBSTR(CAST(Now.timestamp AS STRING), 1, 10) = Today.date);