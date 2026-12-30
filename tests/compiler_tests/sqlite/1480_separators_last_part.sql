-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_E AS (SELECT * FROM (
  
    SELECT
      'ada' AS name,
      'ada@analytical.org' AS email
   UNION ALL
  
    SELECT
      'ken' AS name,
      'ken@bell-labs.com' AS email
  
) AS UNUSED_TABLE_NAME  )
SELECT
  E.name AS name,
  (CASE WHEN (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(SPLIT(E.email, '.'))) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(SPLIT(E.email, '.'))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(SPLIT(E.email, '.'))) - (1) END) < 0 THEN NULL ELSE JSON_EXTRACT(SPLIT(E.email, '.'), '$[' || (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(SPLIT(E.email, '.'))) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(SPLIT(E.email, '.'))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(SPLIT(E.email, '.'))) - (1) END) || ']') END) AS tld
FROM
  t_0_E AS E ORDER BY name NULLS LAST;