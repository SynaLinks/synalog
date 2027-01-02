-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Team;
CREATE TABLE synalog_home.synalog_home.Team AS WITH t_0_Teams AS (SELECT * FROM (
  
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

-- Interacting with table synalog_home.synalog_home.Team

WITH t_5_Clients AS (SELECT * FROM (
  
    SELECT
      100 AS client_id,
      'acme' AS client
   UNION ALL
  
    SELECT
      200 AS client_id,
      'globex' AS client
  
) AS UNUSED_TABLE_NAME  ),
t_4_Client AS (SELECT
  Clients.client_id AS client_id,
  Clients.client AS client
FROM
  t_5_Clients AS Clients
GROUP BY 1, 2),
t_6_Engagements AS (SELECT * FROM (
  
    SELECT
      10 AS team_id,
      100 AS client_id
   UNION ALL
  
    SELECT
      20 AS team_id,
      100 AS client_id
   UNION ALL
  
    SELECT
      30 AS team_id,
      200 AS client_id
  
) AS UNUSED_TABLE_NAME  ),
t_1_EngagedWith AS (SELECT
  t_2_Team.team_id AS team_id,
  t_3_Client.client_id AS client_id
FROM
  synalog_home.synalog_home.Team AS t_2_Team, t_4_Client AS t_3_Client, t_6_Engagements AS Engagements
WHERE
  (Engagements.team_id = t_2_Team.team_id) AND
  (Engagements.client_id = t_3_Client.client_id)
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS team_id
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_0_Team.team_id AS synalog_v0
    FROM
      synalog_home.synalog_home.Team AS t_0_Team
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, t_1_EngagedWith AS EngagedWith
    WHERE
      (EngagedWith.team_id = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL) ORDER BY team_id;