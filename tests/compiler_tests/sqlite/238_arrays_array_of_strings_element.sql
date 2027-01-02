-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 0 < 0 THEN NULL ELSE JSON_EXTRACT(JSON_ARRAY('x', 'y'), '$[' || 0 || ']') END) AS e;