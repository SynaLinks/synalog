-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Raw AS (SELECT * FROM (
  
    SELECT
      1 AS v
   UNION ALL
  
    SELECT
      2 AS v
   UNION ALL
  
    SELECT
      3 AS v
   UNION ALL
  
    SELECT
      4 AS v
   UNION ALL
  
    SELECT
      5 AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Raw.v AS v,
  (CASE WHEN TYPEOF((Raw.v) * (2)) = 'real' AND TYPEOF(Raw.v) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Raw.v) * (2) END) AS doubled,
  (CASE WHEN TYPEOF(((Raw.v) * (2)) + (10)) = 'real' AND TYPEOF(Raw.v) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((Raw.v) * (2)) + (10) END) AS plus_ten
FROM
  t_0_Raw AS Raw
WHERE
  (Raw.v > 2) ORDER BY v NULLS LAST;