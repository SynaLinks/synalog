-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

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
  C.id AS id,
  CAST((CASE WHEN (((CASE WHEN TYPEOF((C.id) * (7)) = 'real' AND TYPEOF(C.id) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (C.id) * (7) END)) < 0) <> ((-4) < 0) THEN CEIL(CAST((CASE WHEN TYPEOF((C.id) * (7)) = 'real' AND TYPEOF(C.id) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (C.id) * (7) END) AS REAL) / NULLIF(-4, 0)) ELSE FLOOR(CAST((CASE WHEN TYPEOF((C.id) * (7)) = 'real' AND TYPEOF(C.id) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (C.id) * (7) END) AS REAL) / NULLIF(-4, 0)) END) AS INTEGER) AS q
FROM
  t_0_C AS C ORDER BY id NULLS LAST, q NULLS LAST;