-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

SELECT * FROM (
  
    SELECT
      'and' AS test_name,
      JSON_VALUE(x_5.value, '$' RETURNING SIGNED ERROR ON ERROR) AS x
    FROM
      LATERAL (SELECT synalog_u.value FROM (SELECT (SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(synalog_r.n - 1 ORDER BY synalog_r.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM JSON_TABLE(CONCAT('[', REPEAT('0,', GREATEST(10, 0)), '0]'), '$[*]' COLUMNS (n FOR ORDINALITY)) AS synalog_r WHERE synalog_r.n <= 10) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_5
    WHERE
      ((JSON_VALUE(x_5.value, '$' RETURNING SIGNED ERROR ON ERROR) > 2) AND (JSON_VALUE(x_5.value, '$' RETURNING SIGNED ERROR ON ERROR) < 7))
   UNION ALL
  
    SELECT
      'complex' AS test_name,
      JSON_VALUE(x_5.value, '$' RETURNING SIGNED ERROR ON ERROR) AS x
    FROM
      LATERAL (SELECT synalog_u.value FROM (SELECT (SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(synalog_r.n - 1 ORDER BY synalog_r.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM JSON_TABLE(CONCAT('[', REPEAT('0,', GREATEST(10, 0)), '0]'), '$[*]' COLUMNS (n FOR ORDINALITY)) AS synalog_r WHERE synalog_r.n <= 10) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_5
    WHERE
      (((JSON_VALUE(x_5.value, '$' RETURNING SIGNED ERROR ON ERROR) > 2) AND (JSON_VALUE(x_5.value, '$' RETURNING SIGNED ERROR ON ERROR) < 4)) OR ((JSON_VALUE(x_5.value, '$' RETURNING SIGNED ERROR ON ERROR) > 6) AND (JSON_VALUE(x_5.value, '$' RETURNING SIGNED ERROR ON ERROR) < 9)))
  
) AS UNUSED_TABLE_NAME  ORDER BY test_name IS NULL, test_name, x IS NULL, x ;