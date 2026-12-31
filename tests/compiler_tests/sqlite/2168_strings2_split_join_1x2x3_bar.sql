-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN SPLIT('1|2|3', '|') IS NULL OR '|' IS NULL THEN NULL ELSE COALESCE((SELECT GROUP_CONCAT(value, '|') FROM (SELECT value FROM JSON_EACH(SPLIT('1|2|3', '|')) WHERE value IS NOT NULL ORDER BY key)), '') END) AS s;