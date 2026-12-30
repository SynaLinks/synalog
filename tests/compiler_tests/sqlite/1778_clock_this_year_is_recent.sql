-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  (SELECT date('now') AS date) AS Today
WHERE
  (SYNALOG_INT64(SUBSTR(Today.date, 1, 4)) > 2025);