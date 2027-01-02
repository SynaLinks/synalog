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

WITH t_0_Person AS (SELECT * FROM (
  
    SELECT
      CAST(tuple(30, 'Alice') AS Tuple(age Nullable(Int64), name Nullable(String))) AS info
   UNION ALL
  
    SELECT
      CAST(tuple(25, 'Bob') AS Tuple(age Nullable(Int64), name Nullable(String))) AS info
  
) AS UNUSED_TABLE_NAME  )
SELECT
  tupleElement(Person.info, 'name') AS name
FROM
  t_0_Person AS Person ORDER BY name;