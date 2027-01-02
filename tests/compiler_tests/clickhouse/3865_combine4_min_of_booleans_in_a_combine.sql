-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_1_U AS (SELECT * FROM (
  
    SELECT
      1 AS u
   UNION ALL
  
    SELECT
      2 AS u
  
) AS UNUSED_TABLE_NAME  )
SELECT
  synalog_computed.synalog_v0 AS u,
  synalog_computed.synalog_c0 AS l
FROM
  (SELECT
    *,
    (SELECT
      MIN(false) AS synalog_value
    FROM
      (SELECT 'singleton' as s) as unused_singleton
    WHERE
      (synalog_numbered.synalog_v0 = 1) AND
      (synalog_numbered.synalog_row >= 0)) AS synalog_c0
  FROM (
    SELECT *, row_number() OVER () AS synalog_row
    FROM (
      SELECT
        t_0_U.u AS synalog_v0
      FROM
        t_1_U AS t_0_U
    ) AS synalog_read
  ) AS synalog_numbered) AS synalog_computed ORDER BY u;