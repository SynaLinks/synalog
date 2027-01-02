-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_2_V AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      2 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      2 AS x
   UNION ALL
  
    SELECT
      'c' AS g,
      3 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_1_S AS (SELECT
  V.g AS g,
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE (SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(COALESCE(CAST(synalog_o.v AS CHAR), 'null') ORDER BY synalog_o.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM (SELECT synalog_e.v, ROW_NUMBER() OVER (ORDER BY synalog_e.v IS NULL, synalog_e.v) AS n FROM (SELECT JSON_ARRAYAGG(V.x) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (v JSON PATH '$')) AS synalog_z, LATERAL (SELECT IF(synalog_z.v = CAST(0 AS JSON), CAST(0 AS JSON), synalog_z.v) AS v) AS synalog_e GROUP BY synalog_e.v) AS synalog_o) END) AS s
FROM
  t_2_V AS V
GROUP BY 1)
SELECT * FROM (
SELECT
  t_0_S.g AS g
FROM
  t_1_S AS t_0_S, LATERAL (SELECT synalog_u.value FROM (SELECT t_0_S.s AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_3
WHERE
  (2 = JSON_VALUE(x_3.value, '$' RETURNING SIGNED ERROR ON ERROR))
) AS UNUSED_TABLE_NAME ORDER BY g IS NULL, g;