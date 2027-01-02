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

WITH t_1_A AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      2 AS x
   UNION ALL
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      4 AS x
   UNION ALL
  
    SELECT
      5 AS x
   UNION ALL
  
    SELECT
      6 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_2_B AS (SELECT * FROM (
  
    SELECT
      4 AS x
   UNION ALL
  
    SELECT
      5 AS x
   UNION ALL
  
    SELECT
      6 AS x
   UNION ALL
  
    SELECT
      7 AS x
   UNION ALL
  
    SELECT
      8 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_3_C AS (SELECT * FROM (
  
    SELECT
      2 AS x
   UNION ALL
  
    SELECT
      7 AS x
   UNION ALL
  
    SELECT
      9 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_U AS (SELECT * FROM (
  
    SELECT
      A.x AS x,
      'a' AS src
    FROM
      t_1_A AS A
    WHERE
      (A.x > 7)
   UNION ALL
  
    SELECT
      B.x AS x,
      'b' AS src
    FROM
      t_2_B AS B
    WHERE
      (B.x > 7)
   UNION ALL
  
    SELECT
      C.x AS x,
      'c' AS src
    FROM
      t_3_C AS C
    WHERE
      (C.x > 7)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  U.src AS src,
  (((SUM(U.x)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(U.x)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(U.x)) * toInt8(1)) - (SUM(toFloat64(U.x)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS s
FROM
  t_0_U AS U
GROUP BY 1 ORDER BY src;