-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_Person AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      {contact: {email: 'alice@example.com', phone: '123'}, name: 'Alice'} AS info
   UNION ALL
  
    SELECT
      2 AS id,
      {contact: {email: 'bob@example.com', phone: '456'}, name: 'Bob'} AS info
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Person.id AS id,
  Person.info.name AS name,
  Person.info.contact.email AS email
FROM
  t_0_Person AS Person ORDER BY id;