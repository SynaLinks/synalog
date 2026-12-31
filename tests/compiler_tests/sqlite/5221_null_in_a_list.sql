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
      (CASE WHEN TYPEOF((null) + (1)) = 'real' AND TYPEOF(null) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (null) + (1) END) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Value.id AS id,
  Value.x AS x,
  CASE WHEN (IIF(Value.x IS NULL OR JSON_ARRAY(2, null) IS NULL, null, IN_LIST(Value.x, JSON_ARRAY(2, null)))) THEN 1 ELSE 0 END AS found,
  CASE WHEN NOT (IIF(Value.x IS NULL OR JSON_ARRAY(2, null) IS NULL, null, IN_LIST(Value.x, JSON_ARRAY(2, null)))) THEN 1 ELSE 0 END AS missing
FROM
  t_0_Value AS Value ORDER BY id NULLS LAST;