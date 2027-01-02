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

WITH t_5_V AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      10 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      3 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      4 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      3 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      2 AS x
   UNION ALL
  
    SELECT
      'c' AS g,
      5 AS x
   UNION ALL
  
    SELECT
      'c' AS g,
      null AS x
   UNION ALL
  
    SELECT
      'd' AS g,
      null AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  quantileExactInclusive(0)(V.x) AS low,
  quantileExactInclusive(0.25)(V.x) AS p25,
  quantileExactInclusive(0.5)(V.x) AS half,
  quantileExactInclusive(0.5)(V.x) AS median,
  quantileExactInclusive(0.9)(V.x) AS p90,
  quantileExactInclusive(1)(V.x) AS high
FROM
  t_5_V AS V
GROUP BY 1;