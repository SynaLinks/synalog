-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Customer AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'Ada' AS first,
      'Lovelace' AS last,
      'ada@analytical.org' AS email
   UNION ALL
  
    SELECT
      2 AS id,
      'alan' AS first,
      'TURING' AS last,
      'alan@bletchley.uk' AS email
   UNION ALL
  
    SELECT
      3 AS id,
      'Grace' AS first,
      'Hopper' AS last,
      'grace@navy.mil' AS email
   UNION ALL
  
    SELECT
      4 AS id,
      'Edsger' AS first,
      'Dijkstra' AS last,
      'ewd@utexas.edu' AS email
   UNION ALL
  
    SELECT
      5 AS id,
      'Barbara' AS first,
      'Liskov' AS last,
      'liskov@mit.edu' AS email
   UNION ALL
  
    SELECT
      6 AS id,
      'Ken' AS first,
      'Thompson' AS last,
      'ken@bell-labs.com' AS email
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (CASE WHEN (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(SPLIT(Customer.email, '.'))) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(SPLIT(Customer.email, '.'))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(SPLIT(Customer.email, '.'))) - (1) END) < 0 THEN NULL ELSE JSON_EXTRACT(SPLIT(Customer.email, '.'), '$[' || (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(SPLIT(Customer.email, '.'))) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(SPLIT(Customer.email, '.'))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(SPLIT(Customer.email, '.'))) - (1) END) || ']') END) AS tld,
  SUM(1) AS n
FROM
  t_1_Customer AS Customer
GROUP BY (CASE WHEN (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(SPLIT(Customer.email, '.'))) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(SPLIT(Customer.email, '.'))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(SPLIT(Customer.email, '.'))) - (1) END) < 0 THEN NULL ELSE JSON_EXTRACT(SPLIT(Customer.email, '.'), '$[' || (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(SPLIT(Customer.email, '.'))) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(SPLIT(Customer.email, '.'))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(SPLIT(Customer.email, '.'))) - (1) END) || ']') END) ORDER BY tld NULLS LAST, n NULLS LAST;