-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

DROP TABLE IF EXISTS synalog_home.W;
CREATE TABLE synalog_home.W AS WITH t_0_W_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      x_3.unnested_pod AS x
    FROM
      (select unnest([0, 1]) as unnested_pod) as x_3
   UNION ALL
  
    SELECT
      x_5.unnested_pod AS x
    FROM
      (select unnest([2, 3]) as unnested_pod) as x_5
   UNION ALL
  
    SELECT
      x_7.unnested_pod AS x
    FROM
      (select unnest([4, 5]) as unnested_pod) as x_7
   UNION ALL
  
    SELECT
      x_9.unnested_pod AS x
    FROM
      (select unnest([6, 7]) as unnested_pod) as x_9
   UNION ALL
  
    SELECT
      x_11.unnested_pod AS x
    FROM
      (select unnest([8, 9]) as unnested_pod) as x_11
   UNION ALL
  
    SELECT
      x_13.unnested_pod AS x
    FROM
      (select unnest([10, 11]) as unnested_pod) as x_13
   UNION ALL
  
    SELECT
      x_15.unnested_pod AS x
    FROM
      (select unnest([12, 13]) as unnested_pod) as x_15
   UNION ALL
  
    SELECT
      x_17.unnested_pod AS x
    FROM
      (select unnest([14, 15]) as unnested_pod) as x_17
   UNION ALL
  
    SELECT
      x_19.unnested_pod AS x
    FROM
      (select unnest([16, 17]) as unnested_pod) as x_19
   UNION ALL
  
    SELECT
      x_21.unnested_pod AS x
    FROM
      (select unnest([18, 19]) as unnested_pod) as x_21
  
) AS UNUSED_TABLE_NAME  )
SELECT
  W_MultBodyAggAux.x AS x
FROM
  t_0_W_MultBodyAggAux AS W_MultBodyAggAux
GROUP BY W_MultBodyAggAux.x;

-- Interacting with table synalog_home.W

SELECT
  SUM(1) AS n
FROM
  synalog_home.W AS W;