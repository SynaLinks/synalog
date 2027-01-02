-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_0_S AS (SELECT * FROM (
  
    SELECT
      'north' AS r,
      1 AS d,
      5 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      2 AS d,
      8 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      3 AS d,
      3 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      5 AS d,
      9 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      6 AS d,
      1 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      1 AS d,
      7 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      2 AS d,
      7 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      4 AS d,
      2 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      5 AS d,
      6 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      2 AS d,
      4 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      3 AS d,
      11 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      4 AS d,
      6 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      5 AS d,
      10 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      7 AS d,
      3 AS v
  
) AS UNUSED_TABLE_NAME  ),
t_1_Val AS (SELECT
  t_2_S.v AS v
FROM
  t_0_S AS t_2_S
WHERE
  (t_2_S.r = 'south')
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS d,
  ((((1) + (COALESCE(synalog_computed.synalog_c0, 0))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((1) + (COALESCE(synalog_computed.synalog_c0, 0))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((1) + (COALESCE(synalog_computed.synalog_c0, 0))) * toInt8(1)) - ((toFloat64(1)) + (toFloat64(COALESCE(synalog_computed.synalog_c0, 0))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS rank
FROM
  (SELECT
    *,
    (SELECT
      (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS synalog_value
    FROM
      t_1_Val AS Val
    WHERE
      ifNull((Val.v > synalog_numbered.synalog_v1), 0) AND
      (synalog_numbered.synalog_row >= 0)) AS synalog_c0
  FROM (
    SELECT *, row_number() OVER () AS synalog_row
    FROM (
      SELECT
        S.d AS synalog_v0,
        S.v AS synalog_v1
      FROM
        t_0_S AS S
      WHERE
        (S.r = 'south')
    ) AS synalog_read
  ) AS synalog_numbered) AS synalog_computed ORDER BY d, rank;