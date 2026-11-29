# Gwiaździsty dendryt

[English](README.md) | **Polski**

![Karta-okładka: płatek z tytułem oraz najważniejszymi liczbami](hero.svg)

## W skrócie

- **Pomysł:** Chciałam, żeby wyglądał jak prawdziwy kryształ lodu: gałązki pod kątem 60° oraz nieregularne pierze.
- **Decyzja w SQL:** Rekurencyjne CTE tworzy 28 gałązek, mały własny generator liczb losowych dodaje nieregularności, a funkcja okna AVG() OVER wygładza obrys.
- **Techniki SQL:** 9× SELECT · WHERE · 4× ORDER BY · 4× CASE · 3× agregacje · JOIN · 5× CTE · 3× funkcje okna · 3× UNION
- **Kształt:** 6 ramion · gałązki na ramieniu: 30 · średni kąt 60° · kryształki: 9

## Ramię z bliska

![Jedno ramię płatka: każda gałązka to jeden wiersz wyniku zapytania](arm.svg)

Każda gałązka to jeden wiersz wyniku. Liczby pod ramieniem to `position`, czyli miejsce, w którym gałązka wyrasta.

## Jak czytać płatek

- Jedna gałązka = jeden wiersz wyniku, powtórzony na wszystkich 6 ramionach.
- Miejsce na ramieniu ← `position`
- Długość gałązki ← `length`
- Kąt ← `angle`
- Grubość ← `thickness`
- Kryształek na końcu ← `size`

## Zapytanie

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

## Wynik

<details>
<summary>Pokaż tabelę wyniku (wiersze: 30)</summary>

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

## Dane wejściowe

`data.sql` tworzy trzy tabele kryształu (`crystal`, `branches`, `crystals`) dokładnie takie, z jakich wyrósł ten płatek.
Każda osoba w Kodzie Śniegu dostaje lekko inne wartości, dlatego każdy płatek ma własną kopię.

Tabele wejściowe:

<details>
<summary>crystal (wiersze: 14)</summary>

| id | part | type | position | length | angle | thickness | size |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | crystal_01 | needle | 13 | 9 | 61 | 1 | 0 |
| 2 | crystal_02 | branch | 19 | 21 | 41 | 2 | 0 |
| 3 | crystal_03 | plate | 24 | 5 | 47 | 1.5 | 4 |
| 4 | crystal_04 | branch | 33 | 37 | 39 | 2.5 | 0 |
| 5 | crystal_05 | needle | 36 | 16 | 32 | 1 | 0 |
| 6 | crystal_06 | star | 44 | 35 | 58 | 2 | 3 |
| 7 | crystal_07 | branch | 48 | 40 | 37 | 2.5 | 0 |
| 8 | crystal_08 | plate | 57 | 9 | 48 | 1.5 | 5 |
| 9 | crystal_09 | needle | 62 | 19 | 25 | 1 | 0 |
| 10 | crystal_10 | branch | 70 | 40 | 45 | 2 | 2 |
| 11 | crystal_11 | star | 73 | 19 | 59 | 1.5 | 4 |
| 12 | crystal_12 | needle | 81 | 11 | 36 | 1 | 0 |
| 13 | crystal_13 | branch | 84 | 16 | 52 | 1.5 | 2 |
| 14 | crystal_14 | plate | 92 | 4 | 54 | 1 | 3 |

</details>

<details>
<summary>branches (wiersze: 8)</summary>

| branch_id | position | length | angle |
| --- | --- | --- | --- |
| 1 | 16 | 22 | 55 |
| 2 | 25 | 36 | 48 |
| 3 | 35 | 29 | 53 |
| 4 | 45 | 34 | 39 |
| 5 | 54 | 27 | 43 |
| 6 | 65 | 23 | 56 |
| 7 | 74 | 16 | 39 |
| 8 | 85 | 10 | 45 |

</details>

<details>
<summary>crystals (wiersze: 6)</summary>

| branch_id | size | thickness |
| --- | --- | --- |
| 1 | 3 | 1.5 |
| 2 | 5 | 2 |
| 4 | 6 | 2.5 |
| 5 | 4 | 2 |
| 7 | 5 | 1.5 |
| 8 | 2 | 1 |

</details>

Żeby odtworzyć wynik w [SQLite](https://sqlite.org/):

```bash
sqlite3 flake.db < data.sql
sqlite3 -header -column flake.db < flake.sql
```

<details>
<summary>Płatek w pełnym rozmiarze</summary>

![Płatek śniegu wygenerowany z wyniku zapytania SQL](flake.svg)

</details>

---

Wyhodowany w [Kodzie Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/) dla galerii [Snow Code Collective](https://github.com/snow-code-collective/snowflake-gallery).
