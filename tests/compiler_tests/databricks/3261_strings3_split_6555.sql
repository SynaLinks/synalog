-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ARRAY_SIZE(SPLIT("a\u0024b", REGEXP_REPLACE("\u0024", '([^a-zA-Z0-9])', '\\\\$1'))) AS n,
  (CASE WHEN 0 < 0 THEN NULL ELSE TRY_ELEMENT_AT(SPLIT("a\u0024b", REGEXP_REPLACE("\u0024", '([^a-zA-Z0-9])', '\\\\$1')), CAST(0 AS INT) + 1) END) AS first,
  (CASE WHEN ((ARRAY_SIZE(SPLIT("a\u0024b", REGEXP_REPLACE("\u0024", '([^a-zA-Z0-9])', '\\\\$1')))) - (1)) < 0 THEN NULL ELSE TRY_ELEMENT_AT(SPLIT("a\u0024b", REGEXP_REPLACE("\u0024", '([^a-zA-Z0-9])', '\\\\$1')), CAST(((ARRAY_SIZE(SPLIT("a\u0024b", REGEXP_REPLACE("\u0024", '([^a-zA-Z0-9])', '\\\\$1')))) - (1)) AS INT) + 1) END) AS last;