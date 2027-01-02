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

WITH t_1_X AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      toFloat64(7) AS x
   UNION ALL
  
    SELECT
      2 AS k,
      toFloat64(-7) AS x
   UNION ALL
  
    SELECT
      3 AS k,
      2.5 AS x
   UNION ALL
  
    SELECT
      4 AS k,
      -2.5 AS x
   UNION ALL
  
    SELECT
      5 AS k,
      toFloat64(0) AS x
   UNION ALL
  
    SELECT
      6 AS k,
      null AS x
   UNION ALL
  
    SELECT
      7 AS k,
      0.1 AS x
   UNION ALL
  
    SELECT
      8 AS k,
      -0.75 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_X.k AS k,
  (arrayElement(arrayMap((synalog_a, synalog_b) -> synalog_a % NULLIF(if(synalog_b = -1, -synalog_b, synalog_b), 0), [(t_0_X.x) + ((-3) - (-3))], [(-3) + ((t_0_X.x) - (t_0_X.x))]), 1)) AS v
FROM
  t_1_X AS t_0_X ORDER BY k;