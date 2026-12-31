-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  JSON_ARRAY_LENGTH(JSON_ARRAY(2, 3)) AS n,
  (CASE WHEN 1 < 0 THEN NULL ELSE JSON_EXTRACT(JSON_ARRAY(2, 3), '$[' || 1 || ']') END) AS last;