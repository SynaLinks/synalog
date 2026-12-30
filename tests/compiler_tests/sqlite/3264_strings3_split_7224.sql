-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  JSON_ARRAY_LENGTH(SPLIT('aaa', 'aa')) AS n,
  (CASE WHEN 0 < 0 THEN NULL ELSE JSON_EXTRACT(SPLIT('aaa', 'aa'), '$[' || 0 || ']') END) AS first,
  (CASE WHEN (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(SPLIT('aaa', 'aa'))) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(SPLIT('aaa', 'aa'))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(SPLIT('aaa', 'aa'))) - (1) END) < 0 THEN NULL ELSE JSON_EXTRACT(SPLIT('aaa', 'aa'), '$[' || (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(SPLIT('aaa', 'aa'))) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(SPLIT('aaa', 'aa'))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(SPLIT('aaa', 'aa'))) - (1) END) || ']') END) AS last;