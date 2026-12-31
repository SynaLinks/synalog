-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ARRAY_LENGTH(ARRAY[2, 3]) AS n,
  (CASE WHEN 1 < 0 THEN NULL ELSE ARRAY[2, 3][SAFE_OFFSET(1)] END) AS last;