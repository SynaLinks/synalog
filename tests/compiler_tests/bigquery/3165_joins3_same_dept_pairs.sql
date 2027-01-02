-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      "ann" AS name,
      10 AS dept,
      CAST(null AS INT64) AS boss
   UNION ALL
  
    SELECT
      2 AS id,
      "bob" AS name,
      10 AS dept,
      1 AS boss
   UNION ALL
  
    SELECT
      3 AS id,
      "cid" AS name,
      20 AS dept,
      1 AS boss
   UNION ALL
  
    SELECT
      4 AS id,
      "dee" AS name,
      CAST(null AS INT64) AS dept,
      2 AS boss
   UNION ALL
  
    SELECT
      5 AS id,
      "eve" AS name,
      30 AS dept,
      3 AS boss
   UNION ALL
  
    SELECT
      6 AS id,
      "fay" AS name,
      20 AS dept,
      CAST(null AS INT64) AS boss
  
) AS UNUSED_TABLE_NAME  )
SELECT
  E.name AS a,
  t_0_E.name AS b
FROM
  t_1_E AS E, t_1_E AS t_0_E
WHERE
  (E.id < t_0_E.id) AND
  (t_0_E.dept = E.dept) ORDER BY a NULLS LAST, b NULLS LAST;