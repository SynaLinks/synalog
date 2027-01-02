-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  JSON_EXTRACT(JSON_OBJECT('inner', 'deep'), "$.inner") AS v;