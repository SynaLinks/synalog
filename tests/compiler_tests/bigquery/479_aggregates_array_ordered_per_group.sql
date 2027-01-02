-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT * EXCEPT(synalog_row) REPLACE(IF(l IS NULL, NULL, STRUCT(l AS synalog_l)) AS l) FROM (
SELECT *, ROW_NUMBER() OVER (ORDER BY g NULLS LAST) AS synalog_row FROM (
WITH t_3_V AS (SELECT * FROM (
  
    SELECT
      "x" AS g,
      2 AS k,
      1 AS v
   UNION ALL
  
    SELECT
      "x" AS g,
      1 AS k,
      2 AS v
   UNION ALL
  
    SELECT
      "y" AS g,
      5 AS k,
      3 AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_V.g AS g,
  ARRAY_AGG(t_0_V.v order by t_0_V.k = t_0_V.k desc, [t_0_V.k][offset(0)]) AS l
FROM
  t_3_V AS t_0_V
GROUP BY g ORDER BY g NULLS LAST
) AS _numbered
) AS synalog_rows
ORDER BY synalog_row;