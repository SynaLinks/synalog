-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM((CASE WHEN TYPEOF(((SELECT CASE WHEN typeof(v) = 'real' THEN CAST(ROUND(v) AS INTEGER) ELSE CAST(v AS INTEGER) END FROM (SELECT x_2.value AS v))) * (1000000000)) = 'real' AND TYPEOF((SELECT CASE WHEN typeof(v) = 'real' THEN CAST(ROUND(v) AS INTEGER) ELSE CAST(v AS INTEGER) END FROM (SELECT x_2.value AS v))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((SELECT CASE WHEN typeof(v) = 'real' THEN CAST(ROUND(v) AS INTEGER) ELSE CAST(v AS INTEGER) END FROM (SELECT x_2.value AS v))) * (1000000000) END)) AS t
FROM
  JSON_EACH(JSON_ARRAY(1, 2, 3)) as x_2;