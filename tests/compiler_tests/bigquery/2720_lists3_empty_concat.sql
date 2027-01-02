-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ARRAY_LENGTH(CAST(ARRAY[] AS ARRAY<STRING>)) AS a,
  ARRAY_LENGTH(ARRAY[1, 2]) AS b;