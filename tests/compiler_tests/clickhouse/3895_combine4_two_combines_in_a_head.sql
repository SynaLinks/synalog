-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_1_O AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS c,
      30 AS amt
   UNION ALL
  
    SELECT
      2 AS id,
      'ann' AS c,
      12 AS amt
   UNION ALL
  
    SELECT
      3 AS id,
      'bob' AS c,
      50 AS amt
   UNION ALL
  
    SELECT
      4 AS id,
      'cid' AS c,
      7 AS amt
   UNION ALL
  
    SELECT
      5 AS id,
      'cid' AS c,
      7 AS amt
   UNION ALL
  
    SELECT
      6 AS id,
      'cid' AS c,
      40 AS amt
   UNION ALL
  
    SELECT
      7 AS id,
      'bob' AS c,
      5 AS amt
  
) AS UNUSED_TABLE_NAME  ),
t_3_C AS (SELECT * FROM (
  
    SELECT
      'ann' AS c
   UNION ALL
  
    SELECT
      'bob' AS c
   UNION ALL
  
    SELECT
      'cid' AS c
   UNION ALL
  
    SELECT
      'dee' AS c
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_C.c AS c,
  (SELECT
  (((SUM(O.amt)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(O.amt)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(O.amt)) * toInt8(1)) - (SUM(toFloat64(O.amt)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS synalog_value
FROM
  t_1_O AS O
WHERE
  (O.c = t_0_C.c)) AS t,
  (SELECT
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS synalog_value
FROM
  t_1_O AS t_2_O
WHERE
  (t_2_O.c = t_0_C.c)) AS n
FROM
  t_3_C AS t_0_C ORDER BY c;