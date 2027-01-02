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

WITH t_0_Users AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'Alice' AS name,
      101 AS dept
   UNION ALL
  
    SELECT
      2 AS id,
      'Bob' AS name,
      102 AS dept
   UNION ALL
  
    SELECT
      3 AS id,
      'Charlie' AS name,
      101 AS dept
  
) AS UNUSED_TABLE_NAME  ),
t_1_Departments AS (SELECT * FROM (
  
    SELECT
      101 AS id,
      'Engineering' AS name
   UNION ALL
  
    SELECT
      102 AS id,
      'Marketing' AS name
   UNION ALL
  
    SELECT
      103 AS id,
      'Sales' AS name
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Users.name AS user_name,
  Departments.name AS dept_name
FROM
  t_0_Users AS Users, t_1_Departments AS Departments
WHERE
  (Departments.id = Users.dept) ORDER BY user_name;