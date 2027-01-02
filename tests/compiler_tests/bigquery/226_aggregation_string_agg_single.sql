-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  STRING_AGG(CAST("only" AS STRING), ',') AS s
FROM
  (SELECT 'singleton' as s) as unused_singleton;