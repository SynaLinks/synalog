-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ARRAY_LENGTH(SPLIT("x", ",")) AS n,
  ARRAY_TO_STRING(SPLIT("x", ","), ",") AS s;