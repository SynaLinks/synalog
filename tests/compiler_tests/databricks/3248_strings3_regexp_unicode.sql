-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN "café" RLIKE "[a-z]+" THEN REGEXP_EXTRACT("café", "[a-z]+", 0) END) AS s;