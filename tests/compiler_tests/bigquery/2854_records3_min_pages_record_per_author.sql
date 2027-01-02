-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

CREATE TEMP FUNCTION IF NOT EXISTS synalog_order(json STRING, kind STRING) RETURNS STRING LANGUAGE js AS "if (json === null) return null; const number = (v) => { let t = String(v); const special = {'-Infinity': '0', 'Infinity': '4', 'NaN': '5'}[t]; if (special) return special; const negative = t[0] === '-'; if (negative) t = t.slice(1); const parts = t.toLowerCase().split('e'), digits = parts[0].split('.'); let d = digits.join(''), power = Number(parts[1] || 0) + digits[0].length; while (d[0] === '0') { d = d.slice(1); power--; } while (d[d.length - 1] === '0') d = d.slice(0, -1); if (d === '') return '2'; const key = String(power + 5000) + d; return negative ? '1' + Array.from(key).map(c => String(9 - Number(c))).join('') + '~' : '3' + key + ' '; }; const order = (v, k) => { if (v === null || v === undefined) return '~'; if (Array.isArray(k)) return v.map(e => '1' + order(e, k[0])).join('') + '0'; if (k === 'n') return number(v); if (k === 't') return Array.from(typeof v === 'object' ? JSON.stringify(v) : String(v)).map(c => '1' + c).join('') + '0'; return Object.keys(k).map(f => order(v[f], k[f])).join(''); }; return order(JSON.parse(json), JSON.parse(kind));";
WITH t_3_B AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      "Dune" AS title,
      "herbert" AS author,
      1965 AS year,
      412 AS pages,
      true AS sf
   UNION ALL
  
    SELECT
      2 AS id,
      "Emma" AS title,
      "austen" AS author,
      1815 AS year,
      474 AS pages,
      false AS sf
   UNION ALL
  
    SELECT
      3 AS id,
      "Ubik" AS title,
      "dick" AS author,
      1969 AS year,
      202 AS pages,
      true AS sf
   UNION ALL
  
    SELECT
      4 AS id,
      "Kim" AS title,
      "kipling" AS author,
      1901 AS year,
      368 AS pages,
      false AS sf
   UNION ALL
  
    SELECT
      5 AS id,
      "Solaris" AS title,
      "lem" AS author,
      1961 AS year,
      204 AS pages,
      true AS sf
   UNION ALL
  
    SELECT
      6 AS id,
      "Persuasion" AS title,
      "austen" AS author,
      1817 AS year,
      249 AS pages,
      false AS sf
   UNION ALL
  
    SELECT
      7 AS id,
      "Valis" AS title,
      "dick" AS author,
      1981 AS year,
      271 AS pages,
      true AS sf
  
) AS UNUSED_TABLE_NAME  ),
t_1_M AS (SELECT
  B.author AS author,
  ARRAY_AGG(STRUCT(B.title AS title, B.pages AS v) order by B.pages = B.pages desc, [B.pages][offset(0)], STRUCT(B.title AS title, B.pages AS v) IS NULL, synalog_order(TO_JSON_STRING(STRUCT(B.title AS title, B.pages AS v)), "{\u0022title\u0022:\u0022t\u0022,\u0022v\u0022:\u0022n\u0022}") limit 1)[OFFSET(0)] AS m
FROM
  t_3_B AS B
GROUP BY author)
SELECT
  t_0_M.author AS author,
  t_0_M.m.title AS title,
  t_0_M.m.v AS v
FROM
  t_1_M AS t_0_M ORDER BY author NULLS LAST, title NULLS LAST, v NULLS LAST;