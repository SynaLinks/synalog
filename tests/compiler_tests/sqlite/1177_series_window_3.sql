-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_Reading AS (SELECT * FROM (
  
    SELECT
      1 AS day,
      10 AS value
   UNION ALL
  
    SELECT
      2 AS day,
      12 AS value
   UNION ALL
  
    SELECT
      3 AS day,
      11 AS value
   UNION ALL
  
    SELECT
      4 AS day,
      15 AS value
   UNION ALL
  
    SELECT
      5 AS day,
      18 AS value
   UNION ALL
  
    SELECT
      6 AS day,
      18 AS value
   UNION ALL
  
    SELECT
      7 AS day,
      14 AS value
   UNION ALL
  
    SELECT
      8 AS day,
      20 AS value
   UNION ALL
  
    SELECT
      9 AS day,
      25 AS value
   UNION ALL
  
    SELECT
      10 AS day,
      22 AS value
   UNION ALL
  
    SELECT
      11 AS day,
      22 AS value
   UNION ALL
  
    SELECT
      12 AS day,
      30 AS value
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Reading.day AS day,
  (CASE WHEN TYPEOF(((Reading.value) + (t_0_Reading.value)) + (t_1_Reading.value)) = 'real' AND TYPEOF(Reading.value) = 'integer' AND TYPEOF(t_0_Reading.value) = 'integer' AND TYPEOF(t_1_Reading.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((Reading.value) + (t_0_Reading.value)) + (t_1_Reading.value) END) AS total
FROM
  t_2_Reading AS Reading, t_2_Reading AS t_0_Reading, t_2_Reading AS t_1_Reading
WHERE
  (t_0_Reading.day = (CASE WHEN TYPEOF((Reading.day) - (1)) = 'real' AND TYPEOF(Reading.day) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Reading.day) - (1) END)) AND
  (t_1_Reading.day = (CASE WHEN TYPEOF((Reading.day) - (2)) = 'real' AND TYPEOF(Reading.day) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Reading.day) - (2) END)) ORDER BY day NULLS LAST, total NULLS LAST;