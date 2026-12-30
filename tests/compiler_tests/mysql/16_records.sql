-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_0_Person AS (SELECT * FROM (
  
    SELECT
      JSON_OBJECT('age', 30, 'name', 'Alice') AS info
   UNION ALL
  
    SELECT
      JSON_OBJECT('age', 25, 'name', 'Bob') AS info
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
SELECT
  (JSON_UNQUOTE(NULLIF(JSON_EXTRACT(Person.info, '$."name"'), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin) AS name
FROM
  t_0_Person AS Person
) AS UNUSED_TABLE_NAME ORDER BY name IS NULL, name;