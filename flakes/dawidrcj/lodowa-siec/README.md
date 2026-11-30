# Lodowa sieć

**English** | [Polski](README.pl.md)

![Cover card: the snowflake with its title and key numbers](hero.svg)

## At a glance

- **Author:** [@dawidrcj](https://github.com/dawidrcj)
- **Goal:** The snowflake was meant to look like a web: branches with a large crystal spread wide to the sides, so they join into rings around the centre.
- **Approach:** A JOIN connects the branches table with each branch's crystal from the crystals table. CASE sets a 75° angle for branches whose crystal is larger than 3, while the others keep their own angle. Branch length grows by 40%, crystals are doubled in size, and ORDER BY length DESC makes the longest branches grow first.
- **Key SQL techniques:** JOIN, CASE, ORDER BY
- **All SQL techniques:** SELECT · ORDER BY · CASE · JOIN
- **Shape:** 6 arms · 6 branches per arm · average angle 67° · 6 crystals

## The arm up close

![One arm of the snowflake: every branch is one row of the query result](arm.svg)

Every branch is one row of the result. The numbers under the arm are `position`, the spot where the branch grows.

## How to read the flake

- One branch = one result row, repeated on all 6 arms.
- Position on the arm ← `position`
- Branch length ← `b.length * 1.4`
- Angle ← `CASE WHEN c.size > 3 THEN 75 ELSE b.angle END`
- Thickness ← `thickness`
- Crystal at the tip ← `c.size * 2`

## Query

```sql
SELECT b.position,
       b.length * 1.4 AS length,
       CASE WHEN c.size > 3 THEN 75 ELSE b.angle END AS angle,
       c.thickness,
       c.size * 2 AS size
FROM branches b
JOIN crystals c
  ON b.branch_id = c.branch_id
ORDER BY b.length DESC;
```

## Result

**Result and validation:** The query returned 6 rows, each with all five numeric columns and no NULLs. position: 16 to 84, length: 12.6 to 56, angle: 49° to 75°. Crystals at branch tips: 6.

<details>
<summary>Show the result table (6 rows)</summary>

| position | length | angle | thickness | size |
| --- | --- | --- | --- | --- |
| 44 | 56 | 75 | 2.5 | 12 |
| 26 | 37.8 | 75 | 2 | 10 |
| 53 | 37.8 | 75 | 2 | 8 |
| 16 | 29.4 | 55 | 1.5 | 6 |
| 74 | 25.2 | 75 | 1.5 | 10 |
| 84 | 12.6 | 49 | 1 | 4 |

</details>

## Input data

The three crystal tables this flake grew from. Every Kod Śniegu user gets slightly different values, so each flake keeps its own copy.

<details>
<summary>crystal (14 rows)</summary>

| id | part | type | position | length | angle | thickness | size |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | crystal_01 | needle | 13 | 10 | 61 | 1 | 0 |
| 2 | crystal_02 | branch | 18 | 23 | 44 | 2 | 0 |
| 3 | crystal_03 | plate | 25 | 7 | 47 | 1.5 | 4 |
| 4 | crystal_04 | branch | 30 | 40 | 38 | 2.5 | 0 |
| 5 | crystal_05 | needle | 38 | 14 | 31 | 1 | 0 |
| 6 | crystal_06 | star | 43 | 40 | 59 | 2 | 3 |
| 7 | crystal_07 | branch | 50 | 41 | 35 | 2.5 | 0 |
| 8 | crystal_08 | plate | 56 | 9 | 49 | 1.5 | 5 |
| 9 | crystal_09 | needle | 60 | 20 | 30 | 1 | 0 |
| 10 | crystal_10 | branch | 68 | 39 | 43 | 2 | 2 |
| 11 | crystal_11 | star | 74 | 20 | 56 | 1.5 | 4 |
| 12 | crystal_12 | needle | 78 | 11 | 35 | 1 | 0 |
| 13 | crystal_13 | branch | 87 | 17 | 52 | 1.5 | 2 |
| 14 | crystal_14 | plate | 91 | 5 | 54 | 1 | 3 |

</details>

<details>
<summary>branches (8 rows)</summary>

| branch_id | position | length | angle |
| --- | --- | --- | --- |
| 1 | 16 | 21 | 55 |
| 2 | 26 | 27 | 43 |
| 3 | 36 | 28 | 49 |
| 4 | 44 | 40 | 45 |
| 5 | 53 | 27 | 42 |
| 6 | 65 | 23 | 51 |
| 7 | 74 | 18 | 31 |
| 8 | 84 | 9 | 49 |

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

Live page with the interactive flake: https://olgamironczuk.pl/projekty/kod-sniegu/dawidrcj/lodowa-siec

---

Grown in [Kod Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/) for the [Snow Code Collective](https://github.com/snow-code-collective/snowflake-gallery) gallery.
