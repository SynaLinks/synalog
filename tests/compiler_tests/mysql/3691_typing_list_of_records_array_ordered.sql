-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_4_V AS (SELECT * FROM (
  
    SELECT
      2 AS k,
      'a' AS n
   UNION ALL
  
    SELECT
      1 AS k,
      'b' AS n
  
) AS UNUSED_TABLE_NAME  ),
t_1_L AS (SELECT
  CAST(CONCAT('[', GROUP_CONCAT(JSON_EXTRACT(JSON_ARRAY(JSON_OBJECT('n', V.n)), '$[0]') ORDER BY COALESCE(V.k) IS NULL ASC, COALESCE(V.k) ASC SEPARATOR ','), ']') AS JSON) AS l
FROM
  t_4_V AS V)
SELECT
  (JSON_UNQUOTE(NULLIF(JSON_EXTRACT(NULLIF((CASE WHEN 0 < 0 THEN NULL ELSE JSON_EXTRACT(t_0_L.l, CONCAT('$[', 0, ']')) END), CAST('null' AS JSON)), '$."n"'), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin) AS n
FROM
  t_1_L AS t_0_L;