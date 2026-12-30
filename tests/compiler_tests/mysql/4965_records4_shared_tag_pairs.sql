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
SELECT * FROM (
SELECT
  P.id AS a,
  t_0_P.id AS b
FROM
  t_1_P AS P, t_1_P AS t_0_P, LATERAL (SELECT synalog_u.value FROM (SELECT NULLIF(JSON_EXTRACT(P.r, '$."tags"'), CAST('null' AS JSON)) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_6, LATERAL (SELECT synalog_u.value FROM (SELECT NULLIF(JSON_EXTRACT(t_0_P.r, '$."tags"'), CAST('null' AS JSON)) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_7
WHERE
  (P.id < t_0_P.id) AND
  ((JSON_UNQUOTE(NULLIF(x_6.value, CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin) = (JSON_UNQUOTE(NULLIF(x_7.value, CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin))
GROUP BY 1, 2
) AS UNUSED_TABLE_NAME ORDER BY a IS NULL, a, b IS NULL, b;