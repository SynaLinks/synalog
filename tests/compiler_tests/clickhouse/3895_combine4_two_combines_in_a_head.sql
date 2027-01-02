-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_1_C AS (SELECT * FROM (
  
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
  
) AS UNUSED_TABLE_NAME  ),
t_2_O AS (SELECT * FROM (
  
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
  synalog_computed.synalog_v0 AS c,
  synalog_computed.synalog_c0 AS t,
  synalog_computed.synalog_c1 AS n
FROM
  (SELECT
    *,
    (SELECT
      (((SUM(O.amt)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(O.amt)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(O.amt)) * toInt8(1)) - (SUM(toFloat64(O.amt)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS synalog_value
    FROM
      t_2_O AS O
    WHERE
      (O.c = synalog_numbered.synalog_v0) AND
      (synalog_numbered.synalog_row >= 0)) AS synalog_c0,
    (SELECT
      (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS synalog_value
    FROM
      t_2_O AS t_3_O
    WHERE
      (t_3_O.c = synalog_numbered.synalog_v0) AND
      (synalog_numbered.synalog_row >= 0)) AS synalog_c1
  FROM (
    SELECT *, row_number() OVER () AS synalog_row
    FROM (
      SELECT
        t_0_C.c AS synalog_v0
      FROM
        t_1_C AS t_0_C
    ) AS synalog_read
  ) AS synalog_numbered) AS synalog_computed ORDER BY c;