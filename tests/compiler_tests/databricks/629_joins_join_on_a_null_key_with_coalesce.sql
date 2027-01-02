-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  "none" AS k
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (COALESCE(null, "none") = "none");