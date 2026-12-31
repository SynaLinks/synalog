-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_2_V AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      2 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      4 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_1_G AS (SELECT
  V.g AS g
FROM
  t_2_V AS V
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS g,
  synalog_computed.synalog_c0 AS t
FROM
  (SELECT
    *,
    (SELECT
      (((SUM(t_3_V.x)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(t_3_V.x)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(t_3_V.x)) * toInt8(1)) - (SUM(toFloat64(t_3_V.x)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS synalog_value
    FROM
      t_2_V AS t_3_V
    WHERE
      (t_3_V.g = synalog_numbered.synalog_v0) AND
      (synalog_numbered.synalog_row >= 0)) AS synalog_c0
  FROM (
    SELECT *, row_number() OVER () AS synalog_row
    FROM (
      SELECT
        t_0_G.g AS synalog_v0
      FROM
        t_1_G AS t_0_G
    ) AS synalog_read
  ) AS synalog_numbered) AS synalog_computed ORDER BY g;