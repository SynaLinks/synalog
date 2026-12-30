-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN ((ARRAY_SIZE(SPLIT("a,b,c", REGEXP_REPLACE(",", '([^a-zA-Z0-9])', '\\\\$1')))) - (1)) < 0 THEN NULL ELSE TRY_ELEMENT_AT(SPLIT("a,b,c", REGEXP_REPLACE(",", '([^a-zA-Z0-9])', '\\\\$1')), CAST(((ARRAY_SIZE(SPLIT("a,b,c", REGEXP_REPLACE(",", '([^a-zA-Z0-9])', '\\\\$1')))) - (1)) AS INT) + 1) END) AS s;