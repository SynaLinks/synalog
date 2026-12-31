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
      'ann' AS u,
      31 AS age
   UNION ALL
  
    SELECT
      'bob' AS u,
      25 AS age
   UNION ALL
  
    SELECT
      'cid' AS u,
      40 AS age
   UNION ALL
  
    SELECT
      'dee' AS u,
      19 AS age
   UNION ALL
  
    SELECT
      'eve' AS u,
      52 AS age
   UNION ALL
  
    SELECT
      'fay' AS u,
      28 AS age
   UNION ALL
  
    SELECT
      'gus' AS u,
      35 AS age
  
) AS UNUSED_TABLE_NAME  ),
t_3_F AS (SELECT * FROM (
  
    SELECT
      'ann' AS a,
      'bob' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'cid' AS b
   UNION ALL
  
    SELECT
      'cid' AS a,
      'dee' AS b
   UNION ALL
  
    SELECT
      'dee' AS a,
      'cid' AS b
   UNION ALL
  
    SELECT
      'eve' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'fay' AS a,
      'fay' AS b
   UNION ALL
  
    SELECT
      'ann' AS a,
      'cid' AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  1 AS x
FROM
  (SELECT
    *,
    ((SELECT
      MIN(1) AS synalog_value
    FROM
      t_1_U AS t_2_U
    WHERE
      ifNull((t_2_U.age < synalog_numbered.synalog_v0), 0) AND
      ((SELECT
        MIN(1) AS synalog_value
      FROM
        t_3_F AS F
      WHERE
        (F.a = 'gus') AND
        (F.b = t_2_U.u)) IS NULL) AND
      (synalog_numbered.synalog_row >= 0)) IS NULL) AS synalog_c0
  FROM (
    SELECT *, row_number() OVER () AS synalog_row
    FROM (
      SELECT
        t_0_U.age AS synalog_v0
      FROM
        t_1_U AS t_0_U
      WHERE
        (t_0_U.u = 'gus')
    ) AS synalog_read
  ) AS synalog_numbered) AS synalog_computed
WHERE
  synalog_computed.synalog_c0;