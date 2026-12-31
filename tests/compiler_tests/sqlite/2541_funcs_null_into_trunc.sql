-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN null < 0 THEN CEIL(null) ELSE FLOOR(null) END) AS v;