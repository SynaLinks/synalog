-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_8.y AS y,
  x_8.m AS m,
  x_8.d AS d
FROM
  UNNEST(ARRAY[((((-1) + (719468))) - (((DIV(((((-1) + (719468))) - (CASE WHEN (((-1) + (719468)) >= 0) THEN 0 ELSE 146096 END)), NULLIF(146097, 0))) * (146097))))]) as x_4, UNNEST(ARRAY[DIV(((((x_4) - (DIV(x_4, NULLIF(1460, 0))))) + (((DIV(x_4, NULLIF(36524, 0))) - (DIV(x_4, NULLIF(146096, 0)))))), NULLIF(365, 0))]) as x_5, UNNEST(ARRAY[((x_4) - (((((365) * (x_5))) + (((DIV(x_5, NULLIF(4, 0))) - (DIV(x_5, NULLIF(100, 0))))))))]) as x_6, UNNEST(ARRAY[((DIV(((((5) * (x_6))) + (2)), NULLIF(153, 0))) + (CASE WHEN (DIV(((((5) * (x_6))) + (2)), NULLIF(153, 0)) < 10) THEN 3 ELSE -9 END))]) as x_7, UNNEST(ARRAY[STRUCT(((((x_6) - (DIV(((((153) * (DIV(((((5) * (x_6))) + (2)), NULLIF(153, 0))))) + (2)), NULLIF(5, 0))))) + (1)) AS d, x_7 AS m, ((((x_5) + (((DIV(((((-1) + (719468))) - (CASE WHEN (((-1) + (719468)) >= 0) THEN 0 ELSE 146096 END)), NULLIF(146097, 0))) * (400))))) + (CASE WHEN (x_7 <= 2) THEN 1 ELSE 0 END)) AS y)]) as x_8;