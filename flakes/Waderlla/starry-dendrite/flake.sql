WITH RECURSIVE
  steps(n) AS (
    SELECT 0
    UNION ALL
    SELECT n + 1 FROM steps WHERE n < 27
  ),
  noise AS (
    SELECT n,
           12 + n * 3 AS p,
           ((n * 1103515245 + 12345) % 2147483648) / 2147483648.0 AS r
    FROM steps
  ),
  outline AS (
    SELECT n, p, r,
           MIN((p - 10) * 0.75, (97 - p) * 0.8) AS reach,
           CASE WHEN n % 4 = 1 THEN 'bough' ELSE 'feather' END AS kind
    FROM noise
  ),
  twigs AS (
    SELECT n, p, r, kind,
           AVG(reach) OVER (ORDER BY n ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS smooth_reach,
           SUM(kind = 'bough') OVER (ORDER BY n) AS bough_no
    FROM outline
  ),
  ranked_crystals AS (
    SELECT ROW_NUMBER() OVER (ORDER BY size DESC, branch_id) AS rank_no,
           size
    FROM crystals
  )
SELECT t.p AS position,
       ROUND(CASE t.kind WHEN 'bough' THEN t.smooth_reach ELSE t.smooth_reach * (0.35 + t.r * 0.3) END, 1) AS length,
       60 AS angle,
       CASE t.kind WHEN 'bough' THEN 1.8 ELSE 0.7 END AS thickness,
       CASE t.kind WHEN 'bough' THEN ROUND(COALESCE(c.size, 3) * 0.6, 1) ELSE 0 END AS size
FROM twigs t
LEFT JOIN ranked_crystals c
  ON t.kind = 'bough' AND c.rank_no = t.bough_no
UNION ALL
SELECT 7, 0, 60, 1.5, 6
UNION ALL
SELECT 97, 0, 60, 1.5, 4.5
ORDER BY position;
