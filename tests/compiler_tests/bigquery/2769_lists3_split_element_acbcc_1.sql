-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 1 < 0 THEN NULL ELSE SPLIT("a,b,c", ",")[SAFE_OFFSET(1)] END) AS e;