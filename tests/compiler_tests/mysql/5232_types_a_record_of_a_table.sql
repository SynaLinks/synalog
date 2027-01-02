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
  people.id AS id
FROM
  people
WHERE
  ((JSON_UNQUOTE(NULLIF(JSON_EXTRACT(people.address, '$."city"'), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin) = 'Lyon')
) AS UNUSED_TABLE_NAME ORDER BY id IS NULL, id;