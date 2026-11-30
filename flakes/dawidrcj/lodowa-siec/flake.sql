SELECT b.position,
       b.length * 1.4 AS length,
       CASE WHEN c.size > 3 THEN 75 ELSE b.angle END AS angle,
       c.thickness,
       c.size * 2 AS size
FROM branches b
JOIN crystals c
  ON b.branch_id = c.branch_id
ORDER BY b.length DESC;
