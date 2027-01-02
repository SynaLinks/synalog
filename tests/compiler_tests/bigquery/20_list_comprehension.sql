-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT * REPLACE(IF(squares IS NULL, NULL, STRUCT(squares AS synalog_l)) AS squares, IF(even_squares IS NULL, NULL, STRUCT(even_squares AS synalog_l)) AS even_squares) FROM (
WITH t_1_Squares AS (SELECT
  ARRAY_AGG(((x_8) * (x_8)) order by x_8 = x_8 desc, [x_8][offset(0)]) AS synalog_value
FROM
  UNNEST(GENERATE_ARRAY(0, 5 - 1)) as x_8),
t_4_EvenSquares AS (SELECT
  ARRAY_AGG(((x_19) * (x_19)) order by x_19 = x_19 desc, [x_19][offset(0)]) AS synalog_value
FROM
  UNNEST(GENERATE_ARRAY(0, 10 - 1)) as x_19
WHERE
  ((MOD(x_19, NULLIF(2, 0))) = 0))
SELECT
  t_0_Squares.synalog_value AS squares,
  EvenSquares.synalog_value AS even_squares
FROM
  t_1_Squares AS t_0_Squares, t_4_EvenSquares AS EvenSquares
) AS synalog_rows;