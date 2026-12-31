-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  COALESCE((SELECT
  SUM(1) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (1 > 5)), 0) AS n;