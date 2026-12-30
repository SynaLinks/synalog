-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 2 < 0 THEN NULL ELSE TRY_ELEMENT_AT(SPLIT("x;y;z", REGEXP_REPLACE(";", '([^a-zA-Z0-9])', '\\\\$1')), CAST(2 AS INT) + 1) END) AS v;