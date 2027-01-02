-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_0_V AS (SELECT * FROM (
  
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
      5 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  synalog_computed.synalog_v0 AS g,
  synalog_computed.synalog_v1 AS x,
  synalog_computed.synalog_c0 AS m
FROM
  (SELECT
    *,
    (SELECT
      MAX(t_1_V.x) AS synalog_value
    FROM
      t_0_V AS t_1_V
    WHERE
      (t_1_V.g = synalog_numbered.synalog_v0) AND
      (synalog_numbered.synalog_row >= 0)) AS synalog_c0
  FROM (
    SELECT *, row_number() OVER () AS synalog_row
    FROM (
      SELECT
        V.g AS synalog_v0,
        V.x AS synalog_v1
      FROM
        t_0_V AS V
    ) AS synalog_read
  ) AS synalog_numbered) AS synalog_computed ORDER BY g, x;