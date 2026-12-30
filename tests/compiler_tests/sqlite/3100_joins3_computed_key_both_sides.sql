-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS name,
      10 AS dept,
      null AS boss
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS name,
      10 AS dept,
      1 AS boss
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS name,
      20 AS dept,
      1 AS boss
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS name,
      null AS dept,
      2 AS boss
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS name,
      30 AS dept,
      3 AS boss
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS name,
      20 AS dept,
      null AS boss
  
) AS UNUSED_TABLE_NAME  ),
t_1_D AS (SELECT * FROM (
  
    SELECT
      10 AS dept,
      'eng' AS dname,
      'paris' AS city
   UNION ALL
  
    SELECT
      20 AS dept,
      'ops' AS dname,
      'lyon' AS city
   UNION ALL
  
    SELECT
      40 AS dept,
      'hr' AS dname,
      'nice' AS city
   UNION ALL
  
    SELECT
      null AS dept,
      'temp' AS dname,
      'lyon' AS city
  
) AS UNUSED_TABLE_NAME  )
SELECT
  E.name AS name,
  D.dname AS dname
FROM
  t_0_E AS E, t_1_D AS D
WHERE
  ((CASE WHEN TYPEOF((E.dept) * (2)) = 'real' AND TYPEOF(E.dept) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (E.dept) * (2) END) = (CASE WHEN TYPEOF((D.dept) + (0)) = 'real' AND TYPEOF(D.dept) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (D.dept) + (0) END)) ORDER BY name NULLS LAST, dname NULLS LAST;