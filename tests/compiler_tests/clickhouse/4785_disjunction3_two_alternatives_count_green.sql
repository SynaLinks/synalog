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

WITH t_1_I AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'red' AS c,
      10 AS p,
      null AS t
   UNION ALL
  
    SELECT
      2 AS id,
      'blue' AS c,
      25 AS p,
      'x' AS t
   UNION ALL
  
    SELECT
      3 AS id,
      'red' AS c,
      40 AS p,
      'y' AS t
   UNION ALL
  
    SELECT
      4 AS id,
      'green' AS c,
      5 AS p,
      null AS t
   UNION ALL
  
    SELECT
      5 AS id,
      'blue' AS c,
      60 AS p,
      'x' AS t
   UNION ALL
  
    SELECT
      6 AS id,
      null AS c,
      30 AS p,
      'z' AS t
   UNION ALL
  
    SELECT
      7 AS id,
      'green' AS c,
      45 AS p,
      'y' AS t
  
) AS UNUSED_TABLE_NAME  ),
t_0_Q_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      1 AS n
    FROM
      t_1_I AS I
    WHERE
      (I.c = 'green')
   UNION ALL
  
    SELECT
      1 AS n
    FROM
      t_1_I AS t_2_I
    WHERE
      (t_2_I.t = 'y')
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (((SUM(Q_MultBodyAggAux.n)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(Q_MultBodyAggAux.n)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(Q_MultBodyAggAux.n)) * toInt8(1)) - (SUM(toFloat64(Q_MultBodyAggAux.n)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  t_0_Q_MultBodyAggAux AS Q_MultBodyAggAux;