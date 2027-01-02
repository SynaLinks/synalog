-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN SPLIT('x.y.z', '.') IS NULL OR '.' IS NULL THEN NULL ELSE COALESCE((SELECT GROUP_CONCAT(value, '.') FROM (SELECT value FROM JSON_EACH(SPLIT('x.y.z', '.')) WHERE value IS NOT NULL ORDER BY key)), '') END) AS s;