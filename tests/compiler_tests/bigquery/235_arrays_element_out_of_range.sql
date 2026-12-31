-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 5 < 0 THEN NULL ELSE ARRAY[1, 2][SAFE_OFFSET(5)] END) AS e;