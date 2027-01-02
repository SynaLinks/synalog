-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 2 < 0 THEN NULL ELSE SPLIT("x;y;z", ";")[SAFE_OFFSET(2)] END) AS v;