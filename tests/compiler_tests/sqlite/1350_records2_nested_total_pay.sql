-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Emp AS (SELECT * FROM (
  
    SELECT
      'ann' AS name,
      'eng' AS dept,
      7000 AS salary,
      'paris' AS city
   UNION ALL
  
    SELECT
      'bob' AS name,
      'eng' AS dept,
      5200 AS salary,
      'lyon' AS city
   UNION ALL
  
    SELECT
      'cid' AS name,
      'ops' AS dept,
      4100 AS salary,
      'paris' AS city
   UNION ALL
  
    SELECT
      'dan' AS name,
      'ops' AS dept,
      3900 AS salary,
      'nice' AS city
   UNION ALL
  
    SELECT
      'eve' AS name,
      'sales' AS dept,
      6100 AS salary,
      'lyon' AS city
   UNION ALL
  
    SELECT
      'fay' AS name,
      'sales' AS dept,
      2800 AS salary,
      'paris' AS city
   UNION ALL
  
    SELECT
      'gus' AS name,
      'hr' AS dept,
      4500 AS salary,
      'nice' AS city
   UNION ALL
  
    SELECT
      'hal' AS name,
      'eng' AS dept,
      9100 AS salary,
      'nice' AS city
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Emp.name AS name,
  (SELECT (CASE WHEN TYPEOF((synalog_o0) + (synalog_o1)) = 'real' AND TYPEOF(synalog_o0) = 'integer' AND TYPEOF(synalog_o1) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (synalog_o0) + (synalog_o1) END) FROM (SELECT JSON_EXTRACT(JSON_OBJECT('base', Emp.salary, 'bonus', (CASE WHEN TYPEOF((Emp.salary) - (1000)) = 'real' AND TYPEOF(Emp.salary) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Emp.salary) - (1000) END)), "$.base") AS synalog_o0, JSON_EXTRACT(JSON_OBJECT('base', Emp.salary, 'bonus', (CASE WHEN TYPEOF((Emp.salary) - (1000)) = 'real' AND TYPEOF(Emp.salary) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Emp.salary) - (1000) END)), "$.bonus") AS synalog_o1)) AS total
FROM
  t_0_Emp AS Emp ORDER BY name NULLS LAST, total NULLS LAST;