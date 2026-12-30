-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_P AS (SELECT * FROM (
  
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
  t_0_P.id AS id
FROM
  t_1_P AS P, t_1_P AS t_0_P
WHERE
  (t_0_P.id != 4) AND
  (P.id = 4) AND
  (IF(t_0_P.r.tags IS NULL, NULL, ROW(t_0_P.r.tags IS NULL, TRANSFORM(COALESCE(t_0_P.r.tags, ARRAY[]), synalog_l0 -> ROW(synalog_l0 IS NULL, COALESCE(synalog_l0, ''))))) = IF(P.r.tags IS NULL, NULL, ROW(P.r.tags IS NULL, TRANSFORM(COALESCE(P.r.tags, ARRAY[]), synalog_l0 -> ROW(synalog_l0 IS NULL, COALESCE(synalog_l0, '')))))) ORDER BY id;