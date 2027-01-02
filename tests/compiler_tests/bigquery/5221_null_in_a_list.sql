-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Value AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      1 AS x
   UNION ALL
  
    SELECT
      2 AS id,
      2 AS x
   UNION ALL
  
    SELECT
      3 AS id,
      ((CAST(null AS INT64)) + (1)) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Value.id AS id,
  Value.x AS x,
  CASE WHEN ((CASE WHEN Value.x IS NOT NULL AND ARRAY[2, null] IS NOT NULL THEN EXISTS(SELECT 1 FROM UNNEST(ARRAY[2, null]) AS synalog_m WHERE synalog_m = Value.x) END)) THEN 1 ELSE 0 END AS found,
  CASE WHEN NOT ((CASE WHEN Value.x IS NOT NULL AND ARRAY[2, null] IS NOT NULL THEN EXISTS(SELECT 1 FROM UNNEST(ARRAY[2, null]) AS synalog_m WHERE synalog_m = Value.x) END)) THEN 1 ELSE 0 END AS missing
FROM
  t_0_Value AS Value ORDER BY id NULLS LAST;