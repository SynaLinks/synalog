-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_3_S AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      "north" AS r,
      "ax" AS p,
      3 AS q,
      10.0 AS pr
   UNION ALL
  
    SELECT
      2 AS id,
      "north" AS r,
      "ax" AS p,
      CAST(null AS INT64) AS q,
      10.0 AS pr
   UNION ALL
  
    SELECT
      3 AS id,
      "north" AS r,
      "bo" AS p,
      5 AS q,
      4.0 AS pr
   UNION ALL
  
    SELECT
      4 AS id,
      "south" AS r,
      "ax" AS p,
      1 AS q,
      12.0 AS pr
   UNION ALL
  
    SELECT
      5 AS id,
      "south" AS r,
      "cy" AS p,
      7 AS q,
      CAST(null AS INT64) AS pr
   UNION ALL
  
    SELECT
      6 AS id,
      "south" AS r,
      "cy" AS p,
      2 AS q,
      3.0 AS pr
   UNION ALL
  
    SELECT
      7 AS id,
      "east" AS r,
      "bo" AS p,
      CAST(null AS INT64) AS q,
      CAST(null AS INT64) AS pr
   UNION ALL
  
    SELECT
      8 AS id,
      CAST(null AS STRING) AS r,
      "ax" AS p,
      4 AS q,
      9.0 AS pr
   UNION ALL
  
    SELECT
      9 AS id,
      CAST(null AS STRING) AS r,
      "dz" AS p,
      6 AS q,
      1.0 AS pr
   UNION ALL
  
    SELECT
      10 AS id,
      "east" AS r,
      "dz" AS p,
      8 AS q,
      2.0 AS pr
   UNION ALL
  
    SELECT
      11 AS id,
      "north" AS r,
      "cy" AS p,
      3 AS q,
      6.0 AS pr
   UNION ALL
  
    SELECT
      12 AS id,
      "west" AS r,
      "ax" AS p,
      9 AS q,
      10.0 AS pr
  
) AS UNUSED_TABLE_NAME  ),
t_2_T AS (SELECT
  S.p AS p,
  SUM(S.q) AS t
FROM
  t_3_S AS S
GROUP BY p)
SELECT
  ARRAY_AGG(t_0_T.p order by t_0_T.t != t_0_T.t desc, [t_0_T.t][offset(0)] desc, t_0_T.p != t_0_T.p desc, [t_0_T.p][offset(0)] desc limit 1)[OFFSET(0)] AS b
FROM
  t_2_T AS t_0_T;