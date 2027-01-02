-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_Sorted AS (SELECT
  x_5.unnested_pod AS col0
FROM
  (select unnest(Range(20)) as unnested_pod) as x_5
WHERE
  (((x_5.unnested_pod) % NULLIF(2, 0)) = 0)),
t_0_Top5 AS (SELECT
  x_5.unnested_pod AS col0
FROM
  (select unnest(Range(20)) as unnested_pod) as x_5 ORDER BY col0 LIMIT 5),
t_0_TopEven AS (SELECT
  x_5.unnested_pod AS col0
FROM
  (select unnest(Range(20)) as unnested_pod) as x_5
WHERE
  (((x_5.unnested_pod) % NULLIF(2, 0)) = 0) ORDER BY col0 LIMIT 3)
SELECT * FROM (
  
    SELECT
      'sorted' AS col0,
      Sorted.col0 AS col1
    FROM
      t_0_Sorted AS Sorted
   UNION ALL
  
    SELECT
      'top5' AS col0,
      Top5.col0 AS col1
    FROM
      t_0_Top5 AS Top5
   UNION ALL
  
    SELECT
      'top_even' AS col0,
      TopEven.col0 AS col1
    FROM
      t_0_TopEven AS TopEven
  
) AS UNUSED_TABLE_NAME  ORDER BY col0, col1 ;