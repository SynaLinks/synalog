-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      CAST(CAST(ROW(31, CAST(ROW('paris') AS ROW(city varchar)), 'ann', ARRAY['a', 'b']) AS ROW(age bigint, home ROW(city varchar), name varchar, tags array(varchar))) AS ROW(age double, home ROW(city varchar), name varchar, tags array(varchar))) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      CAST(ROW(null, CAST(ROW('oslo') AS ROW(city varchar)), 'bob', ARRAY[]) AS ROW(age double, home ROW(city varchar), name varchar, tags array(varchar))) AS r
   UNION ALL
  
    SELECT
      3 AS id,
      CAST(CAST(ROW(45, CAST(ROW('paris') AS ROW(city varchar)), 'cid', ARRAY['c']) AS ROW(age bigint, home ROW(city varchar), name varchar, tags array(varchar))) AS ROW(age double, home ROW(city varchar), name varchar, tags array(varchar))) AS r
   UNION ALL
  
    SELECT
      4 AS id,
      CAST(CAST(ROW(22, CAST(ROW(null) AS ROW(city varchar)), 'dee', ARRAY['a']) AS ROW(age bigint, home ROW(city varchar), name varchar, tags array(varchar))) AS ROW(age double, home ROW(city varchar), name varchar, tags array(varchar))) AS r
   UNION ALL
  
    SELECT
      5 AS id,
      CAST(CAST(ROW(38, CAST(ROW('rome') AS ROW(city varchar)), 'eve', ARRAY['b', 'c', 'd']) AS ROW(age bigint, home ROW(city varchar), name varchar, tags array(varchar))) AS ROW(age double, home ROW(city varchar), name varchar, tags array(varchar))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P.r.name AS n
FROM
  t_0_P AS P
WHERE
  (IF(P.r.home IS NULL, NULL, ROW(P.r.home IS NULL, ROW(P.r.home.city IS NULL, COALESCE(P.r.home.city, '')))) = IF(CAST(ROW('nowhere') AS ROW(city varchar)) IS NULL, NULL, ROW(CAST(ROW('nowhere') AS ROW(city varchar)) IS NULL, ROW(CAST(ROW('nowhere') AS ROW(city varchar)).city IS NULL, COALESCE(CAST(ROW('nowhere') AS ROW(city varchar)).city, ''))))) ORDER BY n;