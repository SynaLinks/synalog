-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Place;
CREATE TABLE synalog_home.synalog_home.Place AS WITH t_0_Emp AS (SELECT * FROM (
  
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
  CAST(ROW(Emp.city, Emp.dept) AS ROW(city varchar, dept varchar)) AS p
FROM
  t_0_Emp AS Emp;

-- Interacting with table synalog_home.synalog_home.Place

SELECT
  Place.name AS a,
  t_0_Place.name AS b
FROM
  synalog_home.synalog_home.Place AS Place, synalog_home.synalog_home.Place AS t_0_Place
WHERE
  (Place.name < t_0_Place.name) AND
  (IF(t_0_Place.p IS NULL, NULL, ROW(t_0_Place.p IS NULL, ROW(t_0_Place.p.city IS NULL, COALESCE(t_0_Place.p.city, '')), ROW(t_0_Place.p.dept IS NULL, COALESCE(t_0_Place.p.dept, '')))) = IF(Place.p IS NULL, NULL, ROW(Place.p IS NULL, ROW(Place.p.city IS NULL, COALESCE(Place.p.city, '')), ROW(Place.p.dept IS NULL, COALESCE(Place.p.dept, '')))));