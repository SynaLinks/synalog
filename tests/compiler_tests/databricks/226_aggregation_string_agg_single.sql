-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN COUNT("only") > 0 THEN ARRAY_JOIN(COLLECT_LIST(CAST("only" AS STRING)), ',') END) AS s
FROM
  (SELECT 'singleton' as s) as unused_singleton
HAVING COUNT(*) >= 0;