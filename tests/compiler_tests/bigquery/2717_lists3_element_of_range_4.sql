-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 4 < 0 THEN NULL ELSE GENERATE_ARRAY(0, 5 - 1)[SAFE_OFFSET(4)] END) AS e;