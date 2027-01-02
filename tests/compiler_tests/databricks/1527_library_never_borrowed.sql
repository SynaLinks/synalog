-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Book AS (SELECT * FROM VALUES
  (1, "The Hobbit", "tolkien", 1937),
  (2, "The Fellowship", "tolkien", 1954),
  (3, "The Two Towers", "tolkien", 1954),
  (4, "Dune", "herbert", 1965),
  (5, "Dune Messiah", "herbert", 1969),
  (6, "Emma", "austen", 1815),
  (7, "Persuasion", "austen", 1817),
  (8, "Neuromancer", "gibson", 1984),
  (9, "Count Zero", "gibson", 1986),
  (10, "Foundation", "asimov", 1951)
AS UNUSED_TABLE_NAME(id, title, author, year)),
t_3_Loan AS (SELECT * FROM VALUES
  ("ana", 1, "2026-01-03", "2026-01-20"),
  ("ana", 4, "2026-02-01", "2026-03-15"),
  ("ben", 4, "2026-01-10", "2026-01-12"),
  ("ben", 5, "2026-02-11", "2026-02-25"),
  ("ben", 6, "2026-03-01", "2026-04-02"),
  ("cy", 8, "2026-01-05", "2026-02-28"),
  ("cy", 9, "2026-03-01", "2026-03-09"),
  ("cy", 10, "2026-03-03", "2026-03-04"),
  ("ana", 2, "2026-03-20", "2026-03-30"),
  ("ana", 3, "2026-04-01", "2026-04-10")
AS UNUSED_TABLE_NAME(member, book, out, back)),
t_2_Borrowed AS (SELECT
  Loan.book AS book
FROM
  t_3_Loan AS Loan
GROUP BY 1)
SELECT
  synalog_computed.synalog_v1 AS title
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_0_Book.id AS synalog_v0,
      t_0_Book.title AS synalog_v1
    FROM
      t_1_Book AS t_0_Book
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_2_Borrowed AS Borrowed
    WHERE
      (Borrowed.book = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL);