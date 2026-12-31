-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  "a" AS v,
  "default" AS w
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  ("none" = COALESCE(null, "none"));