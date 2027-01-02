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

WITH t_0_Prime AS (SELECT * FROM (
  
    SELECT
      2 AS col0
   UNION ALL
  
    SELECT
      3 AS col0
   UNION ALL
  
    SELECT
      5 AS col0
   UNION ALL
  
    SELECT
      7 AS col0
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
  
    SELECT
      'odd' AS test_name,
      x_5 AS x
    FROM
      UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 10), x -> x < 10), synalog_e -> ROW(synalog_e))) as pushkin(x_5)
    WHERE
      ((SELECT
        MIN(1) AS synalog_value
      FROM
        synalog_home.synalog_home.Even AS Even
      WHERE
        (Even.col0 = x_5)) IS NULL)
   UNION ALL
  
    SELECT
      'not_prime' AS test_name,
      x_5 AS x
    FROM
      UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 10), x -> x < 10), synalog_e -> ROW(synalog_e))) as pushkin(x_5)
    WHERE
      (x_5 > 1) AND
      ((SELECT
        MIN(1) AS synalog_value
      FROM
        t_0_Prime AS Prime
      WHERE
        (Prime.col0 = x_5)) IS NULL)
   UNION ALL
  
    SELECT
      'even_not_prime' AS test_name,
      Even.col0 AS x
    FROM
      synalog_home.synalog_home.Even AS Even
    WHERE
      ((SELECT
        MIN(1) AS synalog_value
      FROM
        t_0_Prime AS Prime
      WHERE
        (Prime.col0 = Even.col0)) IS NULL)
  
) AS UNUSED_TABLE_NAME  ORDER BY test_name, x ;