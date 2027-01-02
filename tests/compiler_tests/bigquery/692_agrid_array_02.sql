-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 3 < 0 THEN NULL ELSE GENERATE_ARRAY(0, 4 - 1)[SAFE_OFFSET(3)] END) AS v;