-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Even;
CREATE TABLE synalog_home.synalog_home.Even AS SELECT
  x_3 AS col0
FROM
  UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 10), x -> x < 10), synalog_e -> ROW(synalog_e))) as pushkin(x_3)
WHERE
  ((MOD(x_3, NULLIF(2, 0))) = 0);

-- Interacting with table synalog_home.synalog_home.Even

DROP TABLE IF EXISTS synalog_home.synalog_home.Odd;
CREATE TABLE synalog_home.synalog_home.Odd AS SELECT
  x_3 AS col0
FROM
  UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 10), x -> x < 10), synalog_e -> ROW(synalog_e))) as pushkin(x_3)
WHERE
  ((MOD(x_3, NULLIF(2, 0))) = 1);

-- Interacting with table synalog_home.synalog_home.Odd

WITH t_0_AllSquares AS (SELECT * FROM (
  
    SELECT
      Even.col0 AS x,
      ((Even.col0) * (Even.col0)) AS sq,
      'even' AS type
    FROM
      synalog_home.synalog_home.Even AS Even
   UNION ALL
  
    SELECT
      Odd.col0 AS x,
      ((Odd.col0) * (Odd.col0)) AS sq,
      'odd' AS type
    FROM
      synalog_home.synalog_home.Odd AS Odd
  
) AS UNUSED_TABLE_NAME  )
SELECT
  AllSquares.x AS x,
  AllSquares.sq AS sq,
  AllSquares.type AS type
FROM
  t_0_AllSquares AS AllSquares ORDER BY x;