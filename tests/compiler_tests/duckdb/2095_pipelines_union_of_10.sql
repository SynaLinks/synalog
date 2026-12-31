-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_1_W_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      x_4.unnested_pod AS x
    FROM
      (select unnest([0, 1]) as unnested_pod) as x_4
   UNION ALL
  
    SELECT
      x_6.unnested_pod AS x
    FROM
      (select unnest([2, 3]) as unnested_pod) as x_6
   UNION ALL
  
    SELECT
      x_8.unnested_pod AS x
    FROM
      (select unnest([4, 5]) as unnested_pod) as x_8
   UNION ALL
  
    SELECT
      x_10.unnested_pod AS x
    FROM
      (select unnest([6, 7]) as unnested_pod) as x_10
   UNION ALL
  
    SELECT
      x_12.unnested_pod AS x
    FROM
      (select unnest([8, 9]) as unnested_pod) as x_12
   UNION ALL
  
    SELECT
      x_14.unnested_pod AS x
    FROM
      (select unnest([10, 11]) as unnested_pod) as x_14
   UNION ALL
  
    SELECT
      x_16.unnested_pod AS x
    FROM
      (select unnest([12, 13]) as unnested_pod) as x_16
   UNION ALL
  
    SELECT
      x_18.unnested_pod AS x
    FROM
      (select unnest([14, 15]) as unnested_pod) as x_18
   UNION ALL
  
    SELECT
      x_20.unnested_pod AS x
    FROM
      (select unnest([16, 17]) as unnested_pod) as x_20
   UNION ALL
  
    SELECT
      x_22.unnested_pod AS x
    FROM
      (select unnest([18, 19]) as unnested_pod) as x_22
  
) AS UNUSED_TABLE_NAME  ),
t_0_W AS (SELECT
  W_MultBodyAggAux.x AS x
FROM
  t_1_W_MultBodyAggAux AS W_MultBodyAggAux
GROUP BY W_MultBodyAggAux.x)
SELECT
  SUM(1) AS n
FROM
  t_0_W AS W;