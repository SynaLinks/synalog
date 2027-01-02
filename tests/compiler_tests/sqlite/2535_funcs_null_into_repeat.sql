-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN null IS NULL OR 2 IS NULL THEN NULL ELSE REPLACE(HEX(ZEROBLOB(2)), '00', null) END) AS v;