-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_2_B AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'Dune' AS title,
      'herbert' AS author,
      1965 AS year,
      412 AS pages,
      true AS sf
   UNION ALL
  
    SELECT
      2 AS id,
      'Emma' AS title,
      'austen' AS author,
      1815 AS year,
      474 AS pages,
      false AS sf
   UNION ALL
  
    SELECT
      3 AS id,
      'Ubik' AS title,
      'dick' AS author,
      1969 AS year,
      202 AS pages,
      true AS sf
   UNION ALL
  
    SELECT
      4 AS id,
      'Kim' AS title,
      'kipling' AS author,
      1901 AS year,
      368 AS pages,
      false AS sf
   UNION ALL
  
    SELECT
      5 AS id,
      'Solaris' AS title,
      'lem' AS author,
      1961 AS year,
      204 AS pages,
      true AS sf
   UNION ALL
  
    SELECT
      6 AS id,
      'Persuasion' AS title,
      'austen' AS author,
      1817 AS year,
      249 AS pages,
      false AS sf
   UNION ALL
  
    SELECT
      7 AS id,
      'Valis' AS title,
      'dick' AS author,
      1981 AS year,
      271 AS pages,
      true AS sf
  
) AS UNUSED_TABLE_NAME  ),
t_0_L AS (SELECT
  NULLIF(JSON_EXTRACT(CAST(CONCAT('[', GROUP_CONCAT(JSON_EXTRACT(JSON_ARRAY(JSON_OBJECT('pages', B.pages, 'title', B.title)), '$[0]') ORDER BY COALESCE(B.pages) DESC, JSON_OBJECT('pages', B.pages, 'title', B.title) IS NULL ASC, CONCAT((SELECT CASE WHEN synalog_t0.v IS NULL THEN '9' ELSE CONCAT('5', CASE WHEN JSON_TYPE(synalog_t0.v) COLLATE utf8mb4_0900_bin = 'BOOLEAN' THEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin WHEN JSON_TYPE(synalog_t0.v) COLLATE utf8mb4_0900_bin NOT IN ('INTEGER', 'UNSIGNED INTEGER', 'DOUBLE', 'DECIMAL') THEN CONCAT(HEX(JSON_UNQUOTE(synalog_t0.v)), ' ') WHEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin LIKE '-%e-%' THEN CONCAT('2', LPAD(CAST(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin AS DECIMAL(65,30)) + CAST(1e34 AS DECIMAL(65,30)), 66, '0'), '0', LPAD(-CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', -1) AS SIGNED), 3, '0'), LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', 1) AS DECIMAL(20,18)) + 10, 21, '0')) WHEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin LIKE '%e-%' THEN CONCAT('2', LPAD(CAST(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin AS DECIMAL(65,30)) + CAST(1e34 AS DECIMAL(65,30)), 66, '0'), '2', LPAD(999 + CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', -1) AS SIGNED), 3, '0'), LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', 1) AS DECIMAL(20,18)) + 10, 21, '0')) WHEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin LIKE '-%e%' THEN CONCAT('1', LPAD(999 - CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', -1) AS SIGNED), 3, '0'), LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', 1) AS DECIMAL(20,18)) + 10, 21, '0')) WHEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin LIKE '%e%' THEN CONCAT('3', LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', -1) AS SIGNED), 3, '0'), LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', 1) AS DECIMAL(20,18)) + 10, 21, '0')) ELSE CONCAT('2', LPAD(CAST(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin AS DECIMAL(65,30)) + CAST(1e34 AS DECIMAL(65,30)), 66, '0'), '1') END) END FROM JSON_TABLE(JSON_ARRAY(JSON_EXTRACT(JSON_OBJECT('pages', B.pages, 'title', B.title), '$."pages"')), '$[*]' COLUMNS (v JSON PATH '$')) AS synalog_t0), (SELECT CASE WHEN synalog_t0.v IS NULL THEN '9' ELSE CONCAT('5', CASE WHEN JSON_TYPE(synalog_t0.v) COLLATE utf8mb4_0900_bin = 'BOOLEAN' THEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin WHEN JSON_TYPE(synalog_t0.v) COLLATE utf8mb4_0900_bin NOT IN ('INTEGER', 'UNSIGNED INTEGER', 'DOUBLE', 'DECIMAL') THEN CONCAT(HEX(JSON_UNQUOTE(synalog_t0.v)), ' ') WHEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin LIKE '-%e-%' THEN CONCAT('2', LPAD(CAST(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin AS DECIMAL(65,30)) + CAST(1e34 AS DECIMAL(65,30)), 66, '0'), '0', LPAD(-CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', -1) AS SIGNED), 3, '0'), LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', 1) AS DECIMAL(20,18)) + 10, 21, '0')) WHEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin LIKE '%e-%' THEN CONCAT('2', LPAD(CAST(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin AS DECIMAL(65,30)) + CAST(1e34 AS DECIMAL(65,30)), 66, '0'), '2', LPAD(999 + CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', -1) AS SIGNED), 3, '0'), LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', 1) AS DECIMAL(20,18)) + 10, 21, '0')) WHEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin LIKE '-%e%' THEN CONCAT('1', LPAD(999 - CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', -1) AS SIGNED), 3, '0'), LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', 1) AS DECIMAL(20,18)) + 10, 21, '0')) WHEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin LIKE '%e%' THEN CONCAT('3', LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', -1) AS SIGNED), 3, '0'), LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', 1) AS DECIMAL(20,18)) + 10, 21, '0')) ELSE CONCAT('2', LPAD(CAST(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin AS DECIMAL(65,30)) + CAST(1e34 AS DECIMAL(65,30)), 66, '0'), '1') END) END FROM JSON_TABLE(JSON_ARRAY(JSON_EXTRACT(JSON_OBJECT('pages', B.pages, 'title', B.title), '$."title"')), '$[*]' COLUMNS (v JSON PATH '$')) AS synalog_t0)) DESC SEPARATOR ','), ']') AS JSON), '$[0]'), CAST('null' AS JSON)) AS best
FROM
  t_2_B AS B
WHERE
  (B.author = 'herbert'))
SELECT
  (JSON_UNQUOTE(NULLIF(JSON_EXTRACT(L.best, '$."title"'), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin) AS title,
  JSON_VALUE(JSON_EXTRACT(L.best, '$."pages"'), '$' RETURNING SIGNED ERROR ON ERROR) AS pages
FROM
  t_0_L AS L;