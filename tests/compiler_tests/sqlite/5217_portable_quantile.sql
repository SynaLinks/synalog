-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

WITH t_5_V AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      10 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      3 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      4 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      3 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      2 AS x
   UNION ALL
  
    SELECT
      'c' AS g,
      5 AS x
   UNION ALL
  
    SELECT
      'c' AS g,
      null AS x
   UNION ALL
  
    SELECT
      'd' AS g,
      null AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(FLOOR((COUNT(V.x) - 1) * 0) AS INTEGER) || ']') AS REAL) + ((COUNT(V.x) - 1) * 0 - FLOOR((COUNT(V.x) - 1) * 0)) * (CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(CEIL((COUNT(V.x) - 1) * 0) AS INTEGER) || ']') AS REAL) - CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(FLOOR((COUNT(V.x) - 1) * 0) AS INTEGER) || ']') AS REAL)) END) AS low,
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(FLOOR((COUNT(V.x) - 1) * 0.25) AS INTEGER) || ']') AS REAL) + ((COUNT(V.x) - 1) * 0.25 - FLOOR((COUNT(V.x) - 1) * 0.25)) * (CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(CEIL((COUNT(V.x) - 1) * 0.25) AS INTEGER) || ']') AS REAL) - CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(FLOOR((COUNT(V.x) - 1) * 0.25) AS INTEGER) || ']') AS REAL)) END) AS p25,
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(FLOOR((COUNT(V.x) - 1) * 0.5) AS INTEGER) || ']') AS REAL) + ((COUNT(V.x) - 1) * 0.5 - FLOOR((COUNT(V.x) - 1) * 0.5)) * (CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(CEIL((COUNT(V.x) - 1) * 0.5) AS INTEGER) || ']') AS REAL) - CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(FLOOR((COUNT(V.x) - 1) * 0.5) AS INTEGER) || ']') AS REAL)) END) AS half,
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE (json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || ((COUNT(V.x) - 1) / 2) || ']') + json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || (COUNT(V.x) / 2) || ']')) / 2.0 END) AS median,
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(FLOOR((COUNT(V.x) - 1) * 0.9) AS INTEGER) || ']') AS REAL) + ((COUNT(V.x) - 1) * 0.9 - FLOOR((COUNT(V.x) - 1) * 0.9)) * (CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(CEIL((COUNT(V.x) - 1) * 0.9) AS INTEGER) || ']') AS REAL) - CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(FLOOR((COUNT(V.x) - 1) * 0.9) AS INTEGER) || ']') AS REAL)) END) AS p90,
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(FLOOR((COUNT(V.x) - 1) * 1) AS INTEGER) || ']') AS REAL) + ((COUNT(V.x) - 1) * 1 - FLOOR((COUNT(V.x) - 1) * 1)) * (CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(CEIL((COUNT(V.x) - 1) * 1) AS INTEGER) || ']') AS REAL) - CAST(json_extract(json_group_array(V.x ORDER BY V.x) FILTER (WHERE V.x IS NOT NULL), '$[' || CAST(FLOOR((COUNT(V.x) - 1) * 1) AS INTEGER) || ']') AS REAL)) END) AS high
FROM
  t_5_V AS V
GROUP BY V.g;