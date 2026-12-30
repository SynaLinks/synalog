-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  (SELECT datetime('now') AS timestamp) AS Now
WHERE
  (SYNALOG_INT64(SUBSTR(CAST(Now.timestamp AS TEXT), 12, 2)) >= 0) AND
  (SYNALOG_INT64(SUBSTR(CAST(Now.timestamp AS TEXT), 12, 2)) <= 23);