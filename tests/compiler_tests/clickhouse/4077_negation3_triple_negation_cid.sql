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
t_4_F AS (SELECT * FROM (
  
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
  t_0_U.u AS v
FROM
  t_1_U AS t_0_U
WHERE
  NOT (t_0_U.u IS NOT NULL AND if(toTypeName(t_0_U.u) LIKE '%Float%' AND CAST(t_0_U.u AS Nullable(String)) = '-0', '0', CAST(t_0_U.u AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    t_2_U.u AS synalog_k0
  FROM
    t_1_U AS t_2_U
  WHERE
    NOT (t_2_U.u IS NOT NULL AND if(toTypeName(t_2_U.u) LIKE '%Float%' AND CAST(t_2_U.u AS Nullable(String)) = '-0', '0', CAST(t_2_U.u AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
      t_3_U.u AS synalog_k0
    FROM
      t_1_U AS t_3_U
    WHERE
      NOT (t_3_U.u IS NOT NULL AND if(toTypeName(t_3_U.u) LIKE '%Float%' AND CAST(t_3_U.u AS Nullable(String)) = '-0', '0', CAST(t_3_U.u AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
        F.b AS synalog_k0
      FROM
        t_4_F AS F
      WHERE
        (F.a = 'cid')
      GROUP BY 1) AS synalog_m))
    GROUP BY 1) AS synalog_m))
  GROUP BY 1) AS synalog_m)) ORDER BY v;