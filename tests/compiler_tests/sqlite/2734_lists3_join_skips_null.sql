-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN JSON_ARRAY('a', null, 'b') IS NULL OR '-' IS NULL THEN NULL ELSE COALESCE((SELECT GROUP_CONCAT(value, '-') FROM (SELECT value FROM JSON_EACH(JSON_ARRAY('a', null, 'b')) WHERE value IS NOT NULL ORDER BY key)), '') END) AS s;