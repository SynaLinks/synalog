-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET allow_experimental_nullable_tuple_type = 1;
SET transform_null_in = 1;
SET allow_suspicious_types_in_group_by = 1;
SET allow_suspicious_types_in_order_by = 1;
CREATE DATABASE IF NOT EXISTS synalog_home;

DROP TABLE IF EXISTS synalog_home.Person;
CREATE TABLE synalog_home.Person ENGINE = Memory AS WITH t_0_Employees AS (SELECT * FROM (
  
    SELECT
      1 AS person_id,
      'ann' AS name,
      'eng' AS dept,
      10 AS team_id,
      'active' AS status,
      'https://x/ann' AS url
   UNION ALL
  
    SELECT
      2 AS person_id,
      'bob' AS name,
      'eng' AS dept,
      10 AS team_id,
      'active' AS status,
      'https://x/bob' AS url
   UNION ALL
  
    SELECT
      3 AS person_id,
      'cid' AS name,
      'ops' AS dept,
      20 AS team_id,
      'inactive' AS status,
      'https://x/cid' AS url
   UNION ALL
  
    SELECT
      4 AS person_id,
      'dan' AS name,
      'ops' AS dept,
      20 AS team_id,
      'active' AS status,
      'https://x/dan' AS url
   UNION ALL
  
    SELECT
      5 AS person_id,
      'eve' AS name,
      'eng' AS dept,
      30 AS team_id,
      'active' AS status,
      'https://x/eve' AS url
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Employees.person_id AS person_id,
  Employees.name AS name,
  Employees.url AS url
FROM
  t_0_Employees AS Employees
GROUP BY 1, 2, 3;

-- Interacting with table synalog_home.Person

DROP TABLE IF EXISTS synalog_home.Team;
CREATE TABLE synalog_home.Team ENGINE = Memory AS WITH t_0_Teams AS (SELECT * FROM (
  
    SELECT
      10 AS team_id,
      'core' AS team
   UNION ALL
  
    SELECT
      20 AS team_id,
      'infra' AS team
   UNION ALL
  
    SELECT
      30 AS team_id,
      'data' AS team
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Teams.team_id AS team_id,
  Teams.team AS team
FROM
  t_0_Teams AS Teams
GROUP BY 1, 2;

-- Interacting with table synalog_home.Team

DROP TABLE IF EXISTS synalog_home.NextChange;
CREATE TABLE synalog_home.NextChange ENGINE = Memory AS WITH t_1_Events AS (SELECT * FROM (
  
    SELECT
      1 AS person_id,
      10 AS team_id,
      '2022-01-01' AS changed_at
   UNION ALL
  
    SELECT
      1 AS person_id,
      30 AS team_id,
      '2023-06-01' AS changed_at
   UNION ALL
  
    SELECT
      2 AS person_id,
      10 AS team_id,
      '2021-03-01' AS changed_at
   UNION ALL
  
    SELECT
      4 AS person_id,
      20 AS team_id,
      '2020-01-01' AS changed_at
   UNION ALL
  
    SELECT
      4 AS person_id,
      10 AS team_id,
      '2024-02-01' AS changed_at
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Events.person_id AS person_id,
  Events.changed_at AS changed_at,
  MIN(t_0_Events.changed_at) AS next
FROM
  t_1_Events AS Events, t_1_Events AS t_0_Events
WHERE
  (t_0_Events.changed_at > Events.changed_at) AND
  (t_0_Events.person_id = Events.person_id)
GROUP BY 1, 2;

-- Interacting with table synalog_home.NextChange

DROP TABLE IF EXISTS synalog_home.Member;
CREATE TABLE synalog_home.Member ENGINE = Memory AS WITH t_1_Events AS (SELECT * FROM (
  
    SELECT
      1 AS person_id,
      10 AS team_id,
      '2022-01-01' AS changed_at
   UNION ALL
  
    SELECT
      1 AS person_id,
      30 AS team_id,
      '2023-06-01' AS changed_at
   UNION ALL
  
    SELECT
      2 AS person_id,
      10 AS team_id,
      '2021-03-01' AS changed_at
   UNION ALL
  
    SELECT
      4 AS person_id,
      20 AS team_id,
      '2020-01-01' AS changed_at
   UNION ALL
  
    SELECT
      4 AS person_id,
      10 AS team_id,
      '2024-02-01' AS changed_at
  
) AS UNUSED_TABLE_NAME  ),
t_0_Member_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      Person.person_id AS person_id,
      Team.team_id AS team_id,
      Events.changed_at AS valid_from,
      NextChange.next AS valid_to
    FROM
      synalog_home.Person AS Person, synalog_home.Team AS Team, t_1_Events AS Events, synalog_home.NextChange AS NextChange
    WHERE
      (Events.person_id = Person.person_id) AND
      (Events.team_id = Team.team_id) AND
      (NextChange.person_id = Person.person_id) AND
      (NextChange.changed_at = Events.changed_at)
   UNION ALL
  
    SELECT
      t_2_Person.person_id AS person_id,
      t_3_Team.team_id AS team_id,
      t_4_Events.changed_at AS valid_from,
      '9999-12-31' AS valid_to
    FROM
      synalog_home.Person AS t_2_Person, synalog_home.Team AS t_3_Team, t_1_Events AS t_4_Events
    WHERE
      NOT (t_2_Person.person_id IS NOT NULL AND t_4_Events.changed_at IS NOT NULL AND (if(toTypeName(t_2_Person.person_id) LIKE '%Float%' AND CAST(t_2_Person.person_id AS Nullable(String)) = '-0', '0', CAST(t_2_Person.person_id AS Nullable(String))), if(toTypeName(t_4_Events.changed_at) LIKE '%Float%' AND CAST(t_4_Events.changed_at AS Nullable(String)) = '-0', '0', CAST(t_4_Events.changed_at AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
        t_5_NextChange.person_id AS synalog_k0,
        t_5_NextChange.changed_at AS synalog_k1
      FROM
        synalog_home.NextChange AS t_5_NextChange
      GROUP BY 1, 2) AS synalog_m)) AND
      (t_4_Events.person_id = t_2_Person.person_id) AND
      (t_4_Events.team_id = t_3_Team.team_id)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Member_MultBodyAggAux.person_id AS person_id,
  Member_MultBodyAggAux.team_id AS team_id,
  Member_MultBodyAggAux.valid_from AS valid_from,
  Member_MultBodyAggAux.valid_to AS valid_to
FROM
  t_0_Member_MultBodyAggAux AS Member_MultBodyAggAux
GROUP BY 1, 2, 3, 4;

-- Interacting with table synalog_home.Member

SELECT
  Member.person_id AS person_a,
  t_0_Member.person_id AS person_b,
  Member.team_id AS team_id,
  CASE WHEN (Member.valid_from > t_0_Member.valid_from) THEN Member.valid_from ELSE t_0_Member.valid_from END AS valid_from,
  CASE WHEN (Member.valid_to < t_0_Member.valid_to) THEN Member.valid_to ELSE t_0_Member.valid_to END AS valid_to
FROM
  synalog_home.Member AS Member, synalog_home.Member AS t_0_Member
WHERE
  (Member.person_id < t_0_Member.person_id) AND
  (CASE WHEN (Member.valid_from > t_0_Member.valid_from) THEN Member.valid_from ELSE t_0_Member.valid_from END < CASE WHEN (Member.valid_to < t_0_Member.valid_to) THEN Member.valid_to ELSE t_0_Member.valid_to END) AND
  (t_0_Member.team_id = Member.team_id)
GROUP BY 1, 2, 3, 4, 5 ORDER BY person_a, person_b, valid_from;