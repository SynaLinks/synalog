-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  GROUP_CONCAT('only') AS s
FROM
  (SELECT 'singleton' as s) as unused_singleton;