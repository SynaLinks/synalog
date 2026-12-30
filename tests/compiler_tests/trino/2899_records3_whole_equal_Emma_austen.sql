-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_B AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'Dune' AS title,
      'herbert' AS author,
      1965 AS year,
      412 AS pages,
      true AS sf
   UNION ALL
  
    SELECT
      2 AS id,
      'Emma' AS title,
      'austen' AS author,
      1815 AS year,
      474 AS pages,
      false AS sf
   UNION ALL
  
    SELECT
      3 AS id,
      'Ubik' AS title,
      'dick' AS author,
      1969 AS year,
      202 AS pages,
      true AS sf
   UNION ALL
  
    SELECT
      4 AS id,
      'Kim' AS title,
      'kipling' AS author,
      1901 AS year,
      368 AS pages,
      false AS sf
   UNION ALL
  
    SELECT
      5 AS id,
      'Solaris' AS title,
      'lem' AS author,
      1961 AS year,
      204 AS pages,
      true AS sf
   UNION ALL
  
    SELECT
      6 AS id,
      'Persuasion' AS title,
      'austen' AS author,
      1817 AS year,
      249 AS pages,
      false AS sf
   UNION ALL
  
    SELECT
      7 AS id,
      'Valis' AS title,
      'dick' AS author,
      1981 AS year,
      271 AS pages,
      true AS sf
  
) AS UNUSED_TABLE_NAME  )
SELECT
  B.id AS id
FROM
  t_0_B AS B
WHERE
  (IF(CAST(ROW('austen', 'Emma') AS ROW(author varchar, title varchar)) IS NULL, NULL, ROW(CAST(ROW('austen', 'Emma') AS ROW(author varchar, title varchar)) IS NULL, ROW(CAST(ROW('austen', 'Emma') AS ROW(author varchar, title varchar)).author IS NULL, COALESCE(CAST(ROW('austen', 'Emma') AS ROW(author varchar, title varchar)).author, '')), ROW(CAST(ROW('austen', 'Emma') AS ROW(author varchar, title varchar)).title IS NULL, COALESCE(CAST(ROW('austen', 'Emma') AS ROW(author varchar, title varchar)).title, '')))) = IF(CAST(ROW(B.author, B.title) AS ROW(author varchar, title varchar)) IS NULL, NULL, ROW(CAST(ROW(B.author, B.title) AS ROW(author varchar, title varchar)) IS NULL, ROW(CAST(ROW(B.author, B.title) AS ROW(author varchar, title varchar)).author IS NULL, COALESCE(CAST(ROW(B.author, B.title) AS ROW(author varchar, title varchar)).author, '')), ROW(CAST(ROW(B.author, B.title) AS ROW(author varchar, title varchar)).title IS NULL, COALESCE(CAST(ROW(B.author, B.title) AS ROW(author varchar, title varchar)).title, '')))));