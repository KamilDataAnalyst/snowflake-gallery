# Gwiazdy w gwieździe

[English](README.md) | **Polski**

![Karta-okładka: płatek z tytułem oraz najważniejszymi liczbami](hero.svg)

## W skrócie

- **Autor:** [@Waderlla](https://github.com/Waderlla)
- **Pomysł:** Chciałam, żeby płatek tworzyły trzy sześcioramienne gwiazdy, jedna w drugiej, a na końcu każdego ramienia rosła paproć.
- **Decyzja w SQL:** Rekurencyjne CTE ustawia gwiazdy co 12 jednostek, a każda gałązka jest dokładnie tak długa jak jej pozycja, więc szpice sąsiednich ramion się spotykają. Podzapytanie zaczyna paproć tuż za ostatnią gwiazdą.
- **Techniki SQL:** 10× SELECT · 2× WHERE · ORDER BY · CASE · 3× agregacje · 3× CTE · podzapytania · 5× UNION
- **Kształt:** 6 ramion · gałązki na ramieniu: 9 · średni kąt 46° · kryształki: 4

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

## Wynik

<details>
<summary>Pokaż tabelę wyniku (wiersze: 9)</summary>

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

## Dane wejściowe

Trzy tabele kryształu, z których wyrósł ten płatek. Każda osoba w Kodzie Śniegu dostaje lekko inne wartości, dlatego każdy płatek ma własną kopię.

<details>
<summary>crystal (wiersze: 14)</summary>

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
<summary>branches (wiersze: 8)</summary>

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

`data.sql` zawiera te tabele jako SQL, gotowe do wczytania w dowolnej bazie danych.

<details>
<summary>Płatek w pełnym rozmiarze</summary>

![Płatek śniegu wygenerowany z wyniku zapytania SQL](flake.svg)

</details>

---

Wyhodowany w [Kodzie Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/) dla galerii [Snow Code Collective](https://github.com/snow-code-collective/snowflake-gallery).
