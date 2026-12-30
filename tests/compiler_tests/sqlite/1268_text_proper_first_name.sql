-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Customer AS (SELECT * FROM (
  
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
  Customer.id AS id,
  ((UPPER(SUBSTR(Customer.first, 1, 1))) || (LOWER(SUBSTR(Customer.first, 2, (CASE WHEN TYPEOF((LENGTH(Customer.first)) - (1)) = 'real' AND TYPEOF(LENGTH(Customer.first)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (LENGTH(Customer.first)) - (1) END))))) AS first
FROM
  t_0_Customer AS Customer ORDER BY id NULLS LAST, first NULLS LAST;