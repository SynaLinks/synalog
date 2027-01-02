-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_1_P AS (SELECT * FROM (
  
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
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (JSON_UNQUOTE(NULLIF(JSON_EXTRACT(CAST(CONCAT('[', GROUP_CONCAT(JSON_EXTRACT(JSON_ARRAY((JSON_UNQUOTE(NULLIF(JSON_EXTRACT(NULLIF(JSON_EXTRACT(P.r, '$."home"'), CAST('null' AS JSON)), '$."city"'), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin)), '$[0]') ORDER BY COALESCE(JSON_VALUE(JSON_EXTRACT(P.r, '$."age"'), '$' RETURNING SIGNED ERROR ON ERROR)) DESC, COALESCE((JSON_UNQUOTE(NULLIF(JSON_EXTRACT(NULLIF(JSON_EXTRACT(P.r, '$."home"'), CAST('null' AS JSON)), '$."city"'), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin)) DESC SEPARATOR ','), ']') AS JSON), '$[0]'), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin) AS c
FROM
  t_1_P AS P
WHERE
  (JSON_VALUE(JSON_EXTRACT(P.r, '$."age"'), '$' RETURNING SIGNED ERROR ON ERROR) IS NOT null);