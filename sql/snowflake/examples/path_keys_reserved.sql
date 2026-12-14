-- A reserved word as a VARIANT path key.
SELECT v:from, v:select::VARCHAR, v:group FROM t;
SELECT v:start FROM t WHERE v:to > 1;
SELECT v:a.from, v:a[0].select, v:a.b.group::VARCHAR, v:from.a.to FROM t;
SELECT v:not + c, v:select x, v:a.not - 1, v:a[0].select FROM t;
