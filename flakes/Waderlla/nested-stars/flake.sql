WITH RECURSIVE
  frames(n, position) AS (
    SELECT 1, 10
    UNION ALL
    SELECT n + 1, position + 12
    FROM frames
    WHERE n < 3
  ),
  spikes AS (
    SELECT n, position, ROUND(position * 1.732, 1) AS distance
    FROM frames
  ),
  fern(n, position, length) AS (
    SELECT 1, (SELECT MAX(position) FROM frames) + 12, 12
    UNION ALL
    SELECT n + 1, position + 9, length - 2.5
    FROM fern
    WHERE n < 4
  )
SELECT position,
       position AS length,
       60 AS angle,
       ROUND(2.2 - n * 0.3, 1) AS thickness,
       CASE WHEN n > 1 THEN 3 ELSE 0 END AS size
FROM frames
UNION ALL
SELECT 4,
       MIN(60, MAX(distance) + 2.5),
       30,
       2.4,
       4
FROM spikes
UNION ALL
SELECT position, length, 40, 1.4, 0
FROM fern
UNION ALL
SELECT 84, 0, 45, 2, 6
ORDER BY position;
