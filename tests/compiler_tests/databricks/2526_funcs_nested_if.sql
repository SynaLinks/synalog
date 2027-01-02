-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_C AS (SELECT * FROM VALUES
  (1, "AB-001", "north", 12.5E0),
  (2, "AB-017", "south", -3.75E0),
  (3, "XY-200", "north", 0.0E0),
  (4, "XY-031", "east", 7.0E0),
  (5, "QZ-999", "south", -12.25E0),
  (6, "AB-120", "east", 99.9E0)
AS UNUSED_TABLE_NAME(id, code, zone, x))
SELECT
  C.id AS id,
  (CASE WHEN (C.x > 50) THEN "big" ELSE (CASE WHEN (C.x > 0) THEN "pos" ELSE "neg" END) END) AS s
FROM
  t_0_C AS C ORDER BY id NULLS LAST, s NULLS LAST;