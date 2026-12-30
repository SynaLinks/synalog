-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_2_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      JSON_OBJECT('age', 31, 'home', JSON_OBJECT('city', 'paris'), 'name', 'ann', 'tags', JSON_ARRAY('a', 'b')) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      JSON_OBJECT('age', null, 'home', JSON_OBJECT('city', 'oslo'), 'name', 'bob', 'tags', JSON_ARRAY()) AS r
   UNION ALL
  
    SELECT
      3 AS id,
      JSON_OBJECT('age', 45, 'home', JSON_OBJECT('city', 'paris'), 'name', 'cid', 'tags', JSON_ARRAY('c')) AS r
   UNION ALL
  
    SELECT
      4 AS id,
      JSON_OBJECT('age', 22, 'home', JSON_OBJECT('city', null), 'name', 'dee', 'tags', JSON_ARRAY('a')) AS r
   UNION ALL
  
    SELECT
      5 AS id,
      JSON_OBJECT('age', 38, 'home', JSON_OBJECT('city', 'rome'), 'name', 'eve', 'tags', JSON_ARRAY('b', 'c', 'd')) AS r
  
) AS UNUSED_TABLE_NAME  ),
t_1_L AS (SELECT
  (JSON_UNQUOTE(NULLIF(JSON_EXTRACT(NULLIF(JSON_EXTRACT(P.r, '$."home"'), CAST('null' AS JSON)), '$."city"'), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin) AS city,
  JSON_ARRAYAGG(JSON_OBJECT('n', (JSON_UNQUOTE(NULLIF(JSON_EXTRACT(P.r, '$."name"'), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin))) AS l
FROM
  t_2_P AS P
WHERE
  ((JSON_UNQUOTE(NULLIF(JSON_EXTRACT(NULLIF(JSON_EXTRACT(P.r, '$."home"'), CAST('null' AS JSON)), '$."city"'), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin) IS NOT null)
GROUP BY 1)
SELECT * FROM (
SELECT
  t_0_L.city AS city,
  (JSON_UNQUOTE(NULLIF(JSON_EXTRACT(NULLIF(x_3.value, CAST('null' AS JSON)), '$."n"'), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin) AS n
FROM
  t_1_L AS t_0_L, LATERAL (SELECT synalog_u.value FROM (SELECT t_0_L.l AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_3
) AS UNUSED_TABLE_NAME ORDER BY city IS NULL, city, n IS NULL, n;