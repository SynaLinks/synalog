-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      x_5.unnested_pod AS x
    FROM
      (select unnest([1, 2, 3, 4]) as unnested_pod) as x_5
    WHERE
      (x_5.unnested_pod < 2)
   UNION ALL
  
    SELECT
      x_9.unnested_pod AS x
    FROM
      (select unnest([1, 2, 3, 4]) as unnested_pod) as x_9
    WHERE
      (x_9.unnested_pod > 3)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  U_MultBodyAggAux.x AS x
FROM
  t_0_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY U_MultBodyAggAux.x ORDER BY x;