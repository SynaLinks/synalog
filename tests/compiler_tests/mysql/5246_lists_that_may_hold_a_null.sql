-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;
CREATE DATABASE IF NOT EXISTS synalog_home DEFAULT COLLATE utf8mb4_0900_bin;

DROP TABLE IF EXISTS synalog_home.P;
CREATE TABLE synalog_home.P AS WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      5 AS x
   UNION ALL
  
    SELECT
      2 AS i,
      null AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE (SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(COALESCE(CAST(synalog_o.v AS CHAR), 'null') ORDER BY synalog_o.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM (SELECT synalog_e.v, ROW_NUMBER() OVER (ORDER BY synalog_e.v IS NULL, synalog_e.v) AS n FROM (SELECT JSON_ARRAYAGG(T.x) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (v JSON PATH '$')) AS synalog_z, LATERAL (SELECT IF(synalog_z.v = CAST(0 AS JSON), CAST(0 AS JSON), synalog_z.v) AS v) AS synalog_e GROUP BY synalog_e.v) AS synalog_o) END) AS "some",
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE (SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(COALESCE(CAST(synalog_o.v AS CHAR), 'null') ORDER BY synalog_o.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM (SELECT synalog_e.v, ROW_NUMBER() OVER (ORDER BY synalog_e.v IS NULL, synalog_e.v) AS n FROM (SELECT JSON_ARRAYAGG(T.i) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (v JSON PATH '$')) AS synalog_z, LATERAL (SELECT IF(synalog_z.v = CAST(0 AS JSON), CAST(0 AS JSON), synalog_z.v) AS v) AS synalog_e GROUP BY synalog_e.v) AS synalog_o) END) AS "all"
FROM
  t_0_T AS T;

-- Interacting with table synalog_home.P

SELECT * FROM (
SELECT
  P."some" AS "some",
  P."all" AS "all",
  JSON_ARRAY(1, 2) AS known
FROM
  synalog_home.P AS P
) AS UNUSED_TABLE_NAME ORDER BY "some" IS NULL ASC, (SELECT CONCAT(COALESCE(GROUP_CONCAT(CASE WHEN synalog_t0.v IS NULL THEN '9' ELSE CONCAT('5', CASE WHEN JSON_TYPE(synalog_t0.v) COLLATE utf8mb4_0900_bin = 'BOOLEAN' THEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin WHEN JSON_TYPE(synalog_t0.v) COLLATE utf8mb4_0900_bin NOT IN ('INTEGER', 'UNSIGNED INTEGER', 'DOUBLE', 'DECIMAL') THEN CONCAT(HEX(JSON_UNQUOTE(synalog_t0.v)), ' ') WHEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin LIKE '-%e-%' THEN CONCAT('2', LPAD(CAST(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin AS DECIMAL(65,30)) + CAST(1e34 AS DECIMAL(65,30)), 66, '0'), '0', LPAD(-CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', -1) AS SIGNED), 3, '0'), LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', 1) AS DECIMAL(20,18)) + 10, 21, '0')) WHEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin LIKE '%e-%' THEN CONCAT('2', LPAD(CAST(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin AS DECIMAL(65,30)) + CAST(1e34 AS DECIMAL(65,30)), 66, '0'), '2', LPAD(999 + CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', -1) AS SIGNED), 3, '0'), LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', 1) AS DECIMAL(20,18)) + 10, 21, '0')) WHEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin LIKE '-%e%' THEN CONCAT('1', LPAD(999 - CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', -1) AS SIGNED), 3, '0'), LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', 1) AS DECIMAL(20,18)) + 10, 21, '0')) WHEN CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin LIKE '%e%' THEN CONCAT('3', LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', -1) AS SIGNED), 3, '0'), LPAD(CAST(SUBSTRING_INDEX(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin, 'e', 1) AS DECIMAL(20,18)) + 10, 21, '0')) ELSE CONCAT('2', LPAD(CAST(CAST(synalog_t0.v AS CHAR) COLLATE utf8mb4_0900_bin AS DECIMAL(65,30)) + CAST(1e34 AS DECIMAL(65,30)), 66, '0'), '1') END) END ORDER BY synalog_t0.n SEPARATOR ''), ''), '0') FROM JSON_TABLE(JSON_ARRAY("some"), '$[0][*]' COLUMNS (n FOR ORDINALITY, v JSON PATH '$')) AS synalog_t0) ASC;