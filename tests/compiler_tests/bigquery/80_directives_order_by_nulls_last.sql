-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      2 AS x
   UNION ALL
  
    SELECT
      CAST(null AS INT64) AS x
  
) AS UNUSED_TABLE_NAME  ORDER BY x DESC NULLS LAST ;