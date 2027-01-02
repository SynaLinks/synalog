-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE true WHEN 1 THEN 'true' WHEN 0 THEN 'false' END) AS a,
  (CASE false WHEN 1 THEN 'true' WHEN 0 THEN 'false' END) AS b;