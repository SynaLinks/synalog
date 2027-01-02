-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_0_C AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'AB-001' AS code,
      'north' AS zone,
      12.5 AS x
   UNION ALL
  
    SELECT
      2 AS id,
      'AB-017' AS code,
      'south' AS zone,
      -3.75 AS x
   UNION ALL
  
    SELECT
      3 AS id,
      'XY-200' AS code,
      'north' AS zone,
      0.0 AS x
   UNION ALL
  
    SELECT
      4 AS id,
      'XY-031' AS code,
      'east' AS zone,
      7.0 AS x
   UNION ALL
  
    SELECT
      5 AS id,
      'QZ-999' AS code,
      'south' AS zone,
      -12.25 AS x
   UNION ALL
  
    SELECT
      6 AS id,
      'AB-120' AS code,
      'east' AS zone,
      99.9 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (SELECT
    *,
    ((SELECT
      MIN(1) AS synalog_value
    FROM
      (SELECT 'singleton' as s) as unused_singleton
    WHERE
      ifNull((SUBSTR(arrayElement(synalog_numbered.synalog_n1, 1), 1, LENGTH('QZ')) = 'QZ'), 0) AND
      (synalog_numbered.synalog_row >= 0)) IS NULL) AS synalog_c0
  FROM (
    SELECT *, row_number() OVER () AS synalog_row, [synalog_v1] AS synalog_n1
    FROM (
      SELECT
        C.id AS synalog_v0,
        C.code AS synalog_v1
      FROM
        t_0_C AS C
    ) AS synalog_read
  ) AS synalog_numbered) AS synalog_computed
WHERE
  synalog_computed.synalog_c0 ORDER BY id;