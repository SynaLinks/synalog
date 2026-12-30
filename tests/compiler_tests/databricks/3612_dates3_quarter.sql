-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (1, "2024-01-01"),
  (2, "2024-02-28"),
  (3, "2024-02-29"),
  (4, "2023-03-01"),
  (5, "2000-12-31"),
  (6, "1999-07-15"),
  (7, "2026-10-06"),
  (8, "1970-01-01"),
  (9, "2100-02-28"),
  (10, "2004-08-09")
AS UNUSED_TABLE_NAME(id, d))
SELECT
  V.id AS id,
  ((CAST((CASE WHEN ((((CAST(ROUND(CAST(SUBSTR(V.d, 6, 2) AS DECIMAL(38,18))) AS BIGINT)) - (1))) < 0) <> ((3) < 0) THEN CEIL(CAST(((CAST(ROUND(CAST(SUBSTR(V.d, 6, 2) AS DECIMAL(38,18))) AS BIGINT)) - (1)) AS DOUBLE) / NULLIF(3, 0)) ELSE FLOOR(CAST(((CAST(ROUND(CAST(SUBSTR(V.d, 6, 2) AS DECIMAL(38,18))) AS BIGINT)) - (1)) AS DOUBLE) / NULLIF(3, 0)) END) AS BIGINT)) + (1)) AS q
FROM
  t_0_V AS V ORDER BY id NULLS LAST;