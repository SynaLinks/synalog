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
  P.id AS id,
  (CASE WHEN 2 < 0 THEN NULL ELSE ELEMENT_AT(P.r.tags, 2 + 1) END) AS t
FROM
  t_0_P AS P
WHERE
  (CARDINALITY(P.r.tags) > 2) ORDER BY id;