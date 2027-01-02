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
  (if(isNull(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64)))), NULL, tuple(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))) IS NULL, tuple(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'city') IS NULL, COALESCE(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'city'), '')), tuple(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'dept') IS NULL, COALESCE(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'dept'), '')), tuple(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'salary') IS NULL, ifNull(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'salary') <> tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'salary'), 0), ifNull(if(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'salary') <> tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'salary'), NULL, tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'salary')), 0)))) = if(isNull(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64)))), NULL, tuple(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))) IS NULL, tuple(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'city') IS NULL, COALESCE(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'city'), '')), tuple(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'dept') IS NULL, COALESCE(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'dept'), '')), tuple(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'salary') IS NULL, ifNull(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'salary') <> tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'salary'), 0), ifNull(if(tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'salary') <> tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'salary'), NULL, tupleElement(CAST(tuple(Emp.city, Emp.dept, Emp.salary) AS Tuple(city Nullable(String), dept Nullable(String), salary Nullable(Int64))), 'salary')), 0))))) ORDER BY name, dept, salary;