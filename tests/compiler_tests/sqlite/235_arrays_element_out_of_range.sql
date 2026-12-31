-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 5 < 0 THEN NULL ELSE JSON_EXTRACT(JSON_ARRAY(1, 2), '$[' || 5 || ']') END) AS e;