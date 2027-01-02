-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET allow_experimental_nullable_tuple_type = 1;
SET transform_null_in = 1;
SET allow_suspicious_types_in_group_by = 1;
SET allow_suspicious_types_in_order_by = 1;
CREATE DATABASE IF NOT EXISTS synalog_home;

DROP TABLE IF EXISTS synalog_home.Place;
CREATE TABLE synalog_home.Place ENGINE = Memory AS WITH t_0_Emp AS (SELECT * FROM (
  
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
  CAST(tuple(Emp.city, Emp.dept) AS Tuple(city Nullable(String), dept Nullable(String))) AS p
FROM
  t_0_Emp AS Emp;

-- Interacting with table synalog_home.Place

SELECT
  Place.name AS a,
  t_0_Place.name AS b
FROM
  synalog_home.Place AS Place, synalog_home.Place AS t_0_Place
WHERE
  (Place.name < t_0_Place.name) AND
  (if(isNull(t_0_Place.p), NULL, tuple(t_0_Place.p IS NULL, tuple(tupleElement(t_0_Place.p, 'city') IS NULL, COALESCE(tupleElement(t_0_Place.p, 'city'), '')), tuple(tupleElement(t_0_Place.p, 'dept') IS NULL, COALESCE(tupleElement(t_0_Place.p, 'dept'), '')))) = if(isNull(Place.p), NULL, tuple(Place.p IS NULL, tuple(tupleElement(Place.p, 'city') IS NULL, COALESCE(tupleElement(Place.p, 'city'), '')), tuple(tupleElement(Place.p, 'dept') IS NULL, COALESCE(tupleElement(Place.p, 'dept'), '')))));