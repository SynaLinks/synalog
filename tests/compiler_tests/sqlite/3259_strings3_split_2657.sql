-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  JSON_ARRAY_LENGTH(SPLIT('x||y||', '||')) AS n,
  (CASE WHEN 0 < 0 THEN NULL ELSE JSON_EXTRACT(SPLIT('x||y||', '||'), '$[' || 0 || ']') END) AS first,
  (CASE WHEN (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(SPLIT('x||y||', '||'))) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(SPLIT('x||y||', '||'))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(SPLIT('x||y||', '||'))) - (1) END) < 0 THEN NULL ELSE JSON_EXTRACT(SPLIT('x||y||', '||'), '$[' || (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(SPLIT('x||y||', '||'))) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(SPLIT('x||y||', '||'))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(SPLIT('x||y||', '||'))) - (1) END) || ']') END) AS last;