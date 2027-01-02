-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT * EXCEPT(synalog_row) REPLACE(IF(skills IS NULL, NULL, STRUCT(skills AS synalog_l)) AS skills) FROM (
SELECT *, ROW_NUMBER() OVER (ORDER BY name NULLS LAST) AS synalog_row FROM (
WITH t_3_Team AS (SELECT * FROM (
  
    SELECT
      "Alice" AS name,
      "Python" AS skill
   UNION ALL
  
    SELECT
      "Alice" AS name,
      "SQL" AS skill
   UNION ALL
  
    SELECT
      "Bob" AS name,
      "Java" AS skill
   UNION ALL
  
    SELECT
      "Bob" AS name,
      "Python" AS skill
   UNION ALL
  
    SELECT
      "Bob" AS name,
      "Go" AS skill
  
) AS UNUSED_TABLE_NAME  ),
t_0_SkillsByPerson AS (SELECT
  Team.name AS name,
  ARRAY_AGG(Team.skill order by Team.skill = Team.skill desc, [Team.skill][offset(0)]) AS skills
FROM
  t_3_Team AS Team
GROUP BY name)
SELECT
  SkillsByPerson.name AS name,
  SkillsByPerson.skills AS skills
FROM
  t_0_SkillsByPerson AS SkillsByPerson ORDER BY name NULLS LAST
) AS _numbered
) AS synalog_rows
ORDER BY synalog_row;