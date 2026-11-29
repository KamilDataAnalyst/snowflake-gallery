# Nested stars

**English** | [Polski](README.pl.md)

![Cover card: the snowflake with its title and key numbers](hero.svg)

## At a glance

- **Author:** [@Waderlla](https://github.com/Waderlla)
- **Idea:** I wanted three six-pointed stars nested inside each other, with a fern growing at the end of every arm.
- **SQL decision:** A recursive CTE places the stars 12 units apart, and each branch is exactly as long as its position, so the tips of neighbouring arms meet. A subquery starts the fern right after the last star.
- **SQL techniques:** 10× SELECT · 2× WHERE · ORDER BY · CASE · 3× aggregates · 3× CTE · subqueries · 5× UNION
- **Shape:** 6 arms · 9 branches per arm · average angle 46° · 4 crystals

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
```

## Result

<details>
<summary>Show the result table (9 rows)</summary>

| position | length | angle | thickness | size |
| --- | --- | --- | --- | --- |
| 4 | 60 | 30 | 2.4 | 4 |
| 10 | 10 | 60 | 1.9 | 0 |
| 22 | 22 | 60 | 1.6 | 3 |
| 34 | 34 | 60 | 1.3 | 3 |
| 46 | 12 | 40 | 1.4 | 0 |
| 55 | 9.5 | 40 | 1.4 | 0 |
| 64 | 7 | 40 | 1.4 | 0 |
| 73 | 4.5 | 40 | 1.4 | 0 |
| 84 | 0 | 45 | 2 | 6 |

</details>

## Input data

The three crystal tables this flake grew from. Every Kod Śniegu user gets slightly different values, so each flake keeps its own copy.

<details>
<summary>crystal (14 rows)</summary>

| id | part | type | position | length | angle | thickness | size |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | crystal_01 | needle | 10 | 11 | 57 | 1 | 0 |
| 2 | crystal_02 | branch | 17 | 22 | 42 | 2 | 0 |
| 3 | crystal_03 | plate | 22 | 5 | 52 | 1.5 | 4 |
| 4 | crystal_04 | branch | 30 | 38 | 43 | 2.5 | 0 |
| 5 | crystal_05 | needle | 36 | 16 | 26 | 1 | 0 |
| 6 | crystal_06 | star | 44 | 40 | 55 | 2 | 3 |
| 7 | crystal_07 | branch | 50 | 47 | 33 | 2.5 | 0 |
| 8 | crystal_08 | plate | 58 | 9 | 43 | 1.5 | 5 |
| 9 | crystal_09 | needle | 64 | 19 | 29 | 1 | 0 |
| 10 | crystal_10 | branch | 66 | 33 | 40 | 2 | 2 |
| 11 | crystal_11 | star | 74 | 19 | 62 | 1.5 | 4 |
| 12 | crystal_12 | needle | 80 | 13 | 32 | 1 | 0 |
| 13 | crystal_13 | branch | 87 | 18 | 46 | 1.5 | 2 |
| 14 | crystal_14 | plate | 90 | 4 | 54 | 1 | 3 |

</details>

<details>
<summary>branches (8 rows)</summary>

| branch_id | position | length | angle |
| --- | --- | --- | --- |
| 1 | 15 | 22 | 65 |
| 2 | 26 | 29 | 44 |
| 3 | 36 | 22 | 51 |
| 4 | 46 | 41 | 37 |
| 5 | 56 | 27 | 40 |
| 6 | 65 | 21 | 54 |
| 7 | 76 | 20 | 38 |
| 8 | 83 | 11 | 54 |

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
