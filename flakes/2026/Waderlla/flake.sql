WITH RECURSIVE
  wzrost(n) AS (
    SELECT 0
    UNION ALL
    SELECT n + 1 FROM wzrost WHERE n < 27
  ),
  szum AS (
    SELECT n,
           12 + n * 3 AS p,
           ((n * 1103515245 + 12345) % 2147483648) / 2147483648.0 AS r
    FROM wzrost
  ),
  obrys AS (
    SELECT n, p, r,
           MIN((p - 10) * 0.75, (97 - p) * 0.8) AS zasieg,
           CASE WHEN n % 4 = 1 THEN 'konar' ELSE 'pierze' END AS rodzaj
    FROM szum
  ),
  galazki AS (
    SELECT n, p, r, rodzaj,
           AVG(zasieg) OVER (ORDER BY n ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS gladki,
           SUM(rodzaj = 'konar') OVER (ORDER BY n) AS nr_konaru
    FROM obrys
  ),
  krysztalki AS (
    SELECT ROW_NUMBER() OVER (ORDER BY size DESC, branch_id) AS nr,
           size
    FROM crystals
  )
SELECT g.p AS position,
       ROUND(CASE g.rodzaj WHEN 'konar' THEN g.gladki ELSE g.gladki * (0.35 + g.r * 0.3) END, 1) AS length,
       60 AS angle,
       CASE g.rodzaj WHEN 'konar' THEN 1.8 ELSE 0.7 END AS thickness,
       CASE g.rodzaj WHEN 'konar' THEN ROUND(COALESCE(k.size, 3) * 0.6, 1) ELSE 0 END AS size
FROM galazki g
LEFT JOIN krysztalki k
  ON g.rodzaj = 'konar' AND k.nr = g.nr_konaru
UNION ALL
SELECT 7, 0, 60, 1.5, 6
UNION ALL
SELECT 97, 0, 60, 1.5, 4.5
ORDER BY position;
