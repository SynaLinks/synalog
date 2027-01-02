-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_F AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      "12" AS s
   UNION ALL
  
    SELECT
      2 AS i,
      "1.255" AS s
   UNION ALL
  
    SELECT
      3 AS i,
      "abc" AS s
   UNION ALL
  
    SELECT
      4 AS i,
      CAST(null AS STRING) AS s
   UNION ALL
  
    SELECT
      5 AS i,
      "12345" AS s
   UNION ALL
  
    SELECT
      6 AS i,
      "9223372036854775807" AS s
   UNION ALL
  
    SELECT
      7 AS i,
      "9223372036854775808" AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  F.i AS i,
  SAFE_CAST(ROUND(SAFE_CAST(TRIM(CAST(F.s AS STRING)) AS BIGNUMERIC)) AS INT64) AS n,
  SAFE_CAST(F.s AS DECIMAL(5,2)) AS x
FROM
  t_0_F AS F ORDER BY i NULLS LAST;