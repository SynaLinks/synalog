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
  Emp.dept AS dept,
  Emp.salary AS salary
FROM
  t_0_Emp AS Emp
WHERE
  (Emp.salary < 4500) AND
  (IF(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)) IS NULL, NULL, ROW(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)) IS NULL, ROW(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).city IS NULL, COALESCE(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).city, '')), ROW(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).dept IS NULL, COALESCE(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).dept, '')), ROW(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).salary IS NULL, COALESCE(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).salary <> CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).salary, false), CASE WHEN CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).salary = CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).salary THEN CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).salary ELSE 0 END))) = IF(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)) IS NULL, NULL, ROW(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)) IS NULL, ROW(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).city IS NULL, COALESCE(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).city, '')), ROW(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).dept IS NULL, COALESCE(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).dept, '')), ROW(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).salary IS NULL, COALESCE(CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).salary <> CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).salary, false), CASE WHEN CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).salary = CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).salary THEN CAST(ROW(Emp.city, Emp.dept, Emp.salary) AS ROW(city varchar, dept varchar, salary bigint)).salary ELSE 0 END)))) ORDER BY name, dept, salary;