-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_3_L AS (SELECT * FROM (
  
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
  
) AS UNUSED_TABLE_NAME  )
SELECT
  arrayMap(t -> t.2, arraySort(t -> t.1, groupArray(tuple((((- (x_4)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- (x_4)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- (x_4)) * toInt8(1)) - (- (toFloat64(x_4)))) > 4.6e18, 0), 'integer overflow') /* overflow */), x_4)))) AS s
FROM
  t_3_L AS t_0_L
  ARRAY JOIN t_0_L.l AS x_4
WHERE
  (t_0_L.k = 1);