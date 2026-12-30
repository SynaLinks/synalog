-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_RecursiveCte AS (SELECT * FROM (
  SELECT
    Influenced.a AS a,
    Influenced.b AS b,
    0 AS synalog_step
  FROM
    t_2_Influenced AS Influenced
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_Down_RecursiveCte.a AS a,
  t_4_Influenced.b AS b,
  (CASE WHEN TYPEOF((t_3_Down_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_Down_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Down_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Down_RecursiveCte AS t_3_Down_RecursiveCte, t_2_Influenced AS t_4_Influenced
WHERE
  (t_3_Down_RecursiveCte.synalog_step < 6) AND
  (t_4_Influenced.a = t_3_Down_RecursiveCte.b)),
t_0_Down AS (SELECT
  Down_RecursiveCte.a AS a,
  Down_RecursiveCte.b AS b
FROM
  t_1_Down_RecursiveCte AS Down_RecursiveCte
GROUP BY Down_RecursiveCte.a, Down_RecursiveCte.b),
t_5_Book AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'The Hobbit' AS title,
      'tolkien' AS author,
      1937 AS year
   UNION ALL
  
    SELECT
      2 AS id,
      'The Fellowship' AS title,
      'tolkien' AS author,
      1954 AS year
   UNION ALL
  
    SELECT
      3 AS id,
      'The Two Towers' AS title,
      'tolkien' AS author,
      1954 AS year
   UNION ALL
  
    SELECT
      4 AS id,
      'Dune' AS title,
      'herbert' AS author,
      1965 AS year
   UNION ALL
  
    SELECT
      5 AS id,
      'Dune Messiah' AS title,
      'herbert' AS author,
      1969 AS year
   UNION ALL
  
    SELECT
      6 AS id,
      'Emma' AS title,
      'austen' AS author,
      1815 AS year
   UNION ALL
  
    SELECT
      7 AS id,
      'Persuasion' AS title,
      'austen' AS author,
      1817 AS year
   UNION ALL
  
    SELECT
      8 AS id,
      'Neuromancer' AS title,
      'gibson' AS author,
      1984 AS year
   UNION ALL
  
    SELECT
      9 AS id,
      'Count Zero' AS title,
      'gibson' AS author,
      1986 AS year
   UNION ALL
  
    SELECT
      10 AS id,
      'Foundation' AS title,
      'asimov' AS author,
      1951 AS year
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Book.title AS title
FROM
  t_0_Down AS Down, t_5_Book AS Book
WHERE
  (Down.a = 'austen') AND
  (Book.author = Down.b) ORDER BY title NULLS LAST;