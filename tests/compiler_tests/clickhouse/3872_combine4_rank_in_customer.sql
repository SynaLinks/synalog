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
  
) AS UNUSED_TABLE_NAME  )
SELECT
  O.id AS id,
  arrayElement(arrayMap((synalog_o1) -> ((((1) + (synalog_o1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((1) + (synalog_o1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((1) + (synalog_o1)) * toInt8(1)) - ((toFloat64(1)) + (toFloat64(synalog_o1)))) > 4.6e18, 0), 'integer overflow') /* overflow */), [COALESCE((SELECT
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.amt > O.amt) AND
  (t_0_O.c = O.c)), 0)]), 1) AS r
FROM
  t_1_O AS O ORDER BY id;