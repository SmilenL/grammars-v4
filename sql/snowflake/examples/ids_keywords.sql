-- Keywords as names: access, over, first, last, view, and case are lexer keywords.
CREATE OR REPLACE TABLE kw_f (id INTEGER, access VARCHAR(10), over NUMBER(10,2), first NUMBER(10,2), last NUMBER(10,2), "CASE" VARCHAR(10), view VARCHAR(10), payload VARIANT);
SELECT f.access, f.over, f.first, f.last, f.view, f.case FROM kw_f AS f;
SELECT f.access, SUM(f.over), SUM(f.last) FROM kw_f AS f GROUP BY f.access;
SELECT SUM(CASE WHEN f.over BETWEEN f.first AND f.last THEN f.over ELSE 0 END) FROM kw_f AS f;

-- A reserved word as a VARIANT path key.
SELECT f.payload:from::VARCHAR, f.payload:a.select FROM kw_f AS f;

-- Keyword names in a semantic view.
CREATE OR REPLACE SEMANTIC VIEW kw_sv
  TABLES (
    d AS db.sch.kw_d PRIMARY KEY (id),
    f AS db.sch.kw_f PRIMARY KEY (id)
  )
  RELATIONSHIPS (
    f_to_d AS f(access) REFERENCES d
  )
  FACTS (
    f.access AS f.access,
    f.over AS f.over,
    f.last AS f.last
  )
  DIMENSIONS (
    d.view AS d.view,
    f.case AS f.case,
    f.origin AS f.payload:from::VARCHAR
  )
  METRICS (
    f.total_over AS SUM(f.over),
    f.total_last AS SUM(f.last),
    f.total_in_range AS SUM(CASE WHEN f.over BETWEEN f.first AND f.last THEN f.over ELSE 0 END)
  );

-- A logical table named DEFAULT: DEFAULT.amt is a column, not the DEFAULT keyword.
CREATE OR REPLACE SEMANTIC VIEW kw_default_sv
  TABLES (
    DEFAULT AS db.sch.kw_f PRIMARY KEY (id)
  )
  FACTS (
    DEFAULT.amt AS DEFAULT.over
  )
  METRICS (
    DEFAULT.total_amt AS SUM(DEFAULT.amt)
  );

-- These keep their meaning although their first word is now also a name.
SELECT a FROM t GROUP BY a HAVING a = 1 AND LISTAGG(access, ',') WITHIN GROUP (ORDER BY b) = 'a';
SELECT a, b, SUM(c) FROM t GROUP BY CUBE (a, b);
SELECT COALESCE(a, b, 0), LEN(a), LENGTH(a), CONCAT(a, b), LISTAGG(DISTINCT a, ',') FROM t;
SELECT CASE WHEN a = 1 THEN CASE b WHEN 1 THEN 'x' ELSE 'y' END ELSE 'z' END FROM t;
