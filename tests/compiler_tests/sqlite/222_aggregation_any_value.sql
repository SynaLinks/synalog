-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  'a' AS k,
  MIN(7) AS v
FROM
  (SELECT 'singleton' as s) as unused_singleton
GROUP BY ('a' || '');