-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Event AS (SELECT * FROM VALUES
  (1, "2025-12-30 23:15:00", "login", "ana"),
  (2, "2026-01-02 08:05:30", "buy", "ana"),
  (3, "2026-01-15 12:00:00", "login", "ben"),
  (4, "2026-02-01 00:00:01", "buy", "ben"),
  (5, "2026-02-14 18:45:10", "buy", "ana"),
  (6, "2026-02-28 23:59:59", "login", "cy"),
  (7, "2026-03-01 06:30:00", "buy", "cy"),
  (8, "2026-03-15 14:20:00", "refund", "ana"),
  (9, "2026-03-31 09:00:00", "login", "ben"),
  (10, "2026-04-01 10:10:10", "buy", "ben")
AS UNUSED_TABLE_NAME(id, `at`, kind, `user`)),
t_0_Q_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      Event.id AS id
    FROM
      t_1_Event AS Event
    WHERE
      (CAST(ROUND(CAST(SUBSTR(Event.`at`, 12, 2) AS DECIMAL(38,18))) AS BIGINT) >= 23)
   UNION ALL
  
    SELECT
      t_2_Event.id AS id
    FROM
      t_1_Event AS t_2_Event
    WHERE
      (CAST(ROUND(CAST(SUBSTR(t_2_Event.`at`, 12, 2) AS DECIMAL(38,18))) AS BIGINT) < 1)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Q_MultBodyAggAux.id AS id
FROM
  t_0_Q_MultBodyAggAux AS Q_MultBodyAggAux
GROUP BY 1 ORDER BY id NULLS LAST;