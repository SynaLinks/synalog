-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      [1, 2, 3] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST([] AS Array(Nullable(Float64))) AS l
   UNION ALL
  
    SELECT
      3 AS k,
      [7] AS l
   UNION ALL
  
    SELECT
      4 AS k,
      [5, 5, 9, 1] AS l
   UNION ALL
  
    SELECT
      5 AS k,
      CAST([] AS Array(Nullable(Float64))) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.k AS k
FROM
  t_1_L AS t_0_L
WHERE
  (arrayElement(arrayMap(synalog_a -> if(length(synalog_a) = 0, NULL, if(arrayExists(synalog_v -> synalog_v = synalog_v, synalog_a), arrayMin(arrayFilter(synalog_v -> synalog_v = synalog_v, synalog_a)), arrayMin(synalog_a))), [arrayMap(synalog_v -> assumeNotNull(synalog_v), arrayFilter(synalog_v -> synalog_v IS NOT NULL, arrayMap(synalog_u0 -> 1, arrayFilter(synalog_u0 -> (synalog_u0 > 4), t_0_L.l))))]), 1) IS NULL) ORDER BY k;