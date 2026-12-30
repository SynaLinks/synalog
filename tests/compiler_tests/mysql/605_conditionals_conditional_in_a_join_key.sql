-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_0_Name AS (SELECT * FROM (
  
    SELECT
      0 AS p,
      'even' AS n
   UNION ALL
  
    SELECT
      1 AS p,
      'odd' AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
SELECT
  JSON_VALUE(x_6.value, '$' RETURNING SIGNED ERROR ON ERROR) AS x,
  Name.n AS n
FROM
  t_0_Name AS Name, LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(1, 2) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_6
WHERE
  (Name.p = CASE WHEN ((MOD(JSON_VALUE(x_6.value, '$' RETURNING SIGNED ERROR ON ERROR), NULLIF(2, 0))) = 0) THEN 0 ELSE 1 END)
) AS UNUSED_TABLE_NAME ORDER BY x IS NULL, x;