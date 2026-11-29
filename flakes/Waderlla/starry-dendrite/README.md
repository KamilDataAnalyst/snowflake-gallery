# Starry dendrite

**English** | [Polski](README.pl.md)

![Cover card: the snowflake with its title and key numbers](hero.svg)

## At a glance

- **Author:** [@Waderlla](https://github.com/Waderlla)
- **Idea:** I wanted it to look like a real ice crystal, with branches at 60° and irregular feathering.
- **SQL decision:** A recursive CTE generates 28 branches, a small custom random number generator adds irregularity and the AVG() OVER window function smooths the outline.
- **SQL techniques:** 9× SELECT · WHERE · 4× ORDER BY · 4× CASE · 3× aggregates · JOIN · 5× CTE · 3× window functions · 3× UNION
- **Shape:** 6 arms · 30 branches per arm · average angle 60° · 9 crystals

## The arm up close

![One arm of the snowflake: every branch is one row of the query result](arm.svg)

Every branch is one row of the result. The numbers under the arm are `position`, the spot where the branch grows.

## How to read the flake

- One branch = one result row, repeated on all 6 arms.
- Position on the arm ← `position`
- Branch length ← `length`
- Angle ← `angle`
- Thickness ← `thickness`
- Crystal at the tip ← `size`

## Query

```sql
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
```

## Result

<details>
<summary>Show the result table (30 rows)</summary>

| position | length | angle | thickness | size |
| --- | --- | --- | --- | --- |
| 7 | 0 | 60 | 1.5 | 6 |
| 12 | 0.9 | 60 | 0.7 | 0 |
| 15 | 3.8 | 60 | 1.8 | 3.6 |
| 18 | 2.1 | 60 | 0.7 | 0 |
| 21 | 4.2 | 60 | 0.7 | 0 |
| 24 | 3.8 | 60 | 0.7 | 0 |
| 27 | 12.8 | 60 | 1.8 | 3 |
| 30 | 5.6 | 60 | 0.7 | 0 |
| 33 | 9.1 | 60 | 0.7 | 0 |
| 36 | 7.5 | 60 | 0.7 | 0 |
| 39 | 21.8 | 60 | 1.8 | 3 |
| 42 | 9.4 | 60 | 0.7 | 0 |
| 45 | 14.3 | 60 | 0.7 | 0 |
| 48 | 11.4 | 60 | 0.7 | 0 |
| 51 | 30.8 | 60 | 1.8 | 2.4 |
| 54 | 13 | 60 | 0.7 | 0 |
| 57 | 17.7 | 60 | 0.7 | 0 |
| 60 | 12.3 | 60 | 0.7 | 0 |
| 63 | 27.2 | 60 | 1.8 | 1.8 |
| 66 | 10.5 | 60 | 0.7 | 0 |
| 69 | 13 | 60 | 0.7 | 0 |
| 72 | 8.7 | 60 | 0.7 | 0 |
| 75 | 17.6 | 60 | 1.8 | 1.2 |
| 78 | 6.7 | 60 | 0.7 | 0 |
| 81 | 7.6 | 60 | 0.7 | 0 |
| 84 | 4.7 | 60 | 0.7 | 0 |
| 87 | 8 | 60 | 1.8 | 1.8 |
| 90 | 2.6 | 60 | 0.7 | 0 |
| 93 | 2.7 | 60 | 0.7 | 0 |
| 97 | 0 | 60 | 1.5 | 4.5 |

</details>

## Input data

The three crystal tables this flake grew from. Every Kod Śniegu user gets slightly different values, so each flake keeps its own copy.

<details>
<summary>crystal (14 rows)</summary>

| id | part | type | position | length | angle | thickness | size |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | crystal_01 | needle | 12 | 9 | 59 | 1 | 0 |
| 2 | crystal_02 | branch | 18 | 21 | 49 | 2 | 0 |
| 3 | crystal_03 | plate | 24 | 6 | 50 | 1.5 | 4 |
| 4 | crystal_04 | branch | 29 | 44 | 41 | 2.5 | 0 |
| 5 | crystal_05 | needle | 39 | 15 | 30 | 1 | 0 |
| 6 | crystal_06 | star | 44 | 39 | 51 | 2 | 3 |
| 7 | crystal_07 | branch | 51 | 49 | 36 | 2.5 | 0 |
| 8 | crystal_08 | plate | 57 | 7 | 50 | 1.5 | 5 |
| 9 | crystal_09 | needle | 64 | 19 | 23 | 1 | 0 |
| 10 | crystal_10 | branch | 69 | 43 | 42 | 2 | 2 |
| 11 | crystal_11 | star | 74 | 23 | 61 | 1.5 | 4 |
| 12 | crystal_12 | needle | 81 | 10 | 34 | 1 | 0 |
| 13 | crystal_13 | branch | 85 | 17 | 47 | 1.5 | 2 |
| 14 | crystal_14 | plate | 91 | 5 | 55 | 1 | 3 |

</details>

<details>
<summary>branches (8 rows)</summary>

| branch_id | position | length | angle |
| --- | --- | --- | --- |
| 1 | 15 | 19 | 60 |
| 2 | 24 | 37 | 47 |
| 3 | 33 | 23 | 48 |
| 4 | 46 | 42 | 42 |
| 5 | 54 | 31 | 46 |
| 6 | 64 | 26 | 57 |
| 7 | 76 | 19 | 36 |
| 8 | 84 | 10 | 52 |

</details>

<details>
<summary>crystals (6 rows)</summary>

| branch_id | size | thickness |
| --- | --- | --- |
| 1 | 3 | 1.5 |
| 2 | 5 | 2 |
| 4 | 6 | 2.5 |
| 5 | 4 | 2 |
| 7 | 5 | 1.5 |
| 8 | 2 | 1 |

</details>

`data.sql` contains these tables as SQL, ready to load into any database.

<details>
<summary>Full-size snowflake</summary>

![Snowflake generated from a SQL query result](flake.svg)

</details>

---

Grown in [Kod Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/) for the [Snow Code Collective](https://github.com/snow-code-collective/snowflake-gallery) gallery.
