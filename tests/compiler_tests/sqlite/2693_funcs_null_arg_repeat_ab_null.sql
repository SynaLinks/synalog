-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 'ab' IS NULL OR null IS NULL THEN NULL ELSE REPLACE(HEX(ZEROBLOB(null)), '00', 'ab') END) AS v;