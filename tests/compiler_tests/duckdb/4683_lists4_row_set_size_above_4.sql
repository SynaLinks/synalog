-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      [1, 2, 3] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      [] AS l
   UNION ALL
  
    SELECT
      3 AS k,
      [7] AS l
   UNION ALL
  
    SELECT
      4 AS k,
      [5, 5, 9, 1] AS l
   UNION ALL
  
    SELECT
      5 AS k,
      null AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.k AS k,
  LEN((SELECT
  ARRAY_AGG(DISTINCT (CASE WHEN x_6.unnested_pod = 0 THEN x_5.unnested_pod ELSE NULL END) ORDER BY (CASE WHEN x_6.unnested_pod = 0 THEN x_5.unnested_pod ELSE NULL END)) AS synalog_value
FROM
  (select unnest(t_0_L.l) as unnested_pod) as x_5, (select unnest([0]) as unnested_pod) as x_6
WHERE
  (x_5.unnested_pod > 4))) AS v
FROM
  t_1_L AS t_0_L ORDER BY k;