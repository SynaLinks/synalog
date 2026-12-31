-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN '-' IS NOT NULL THEN REPLACE('a.b.c', '.', '-') END) AS s;