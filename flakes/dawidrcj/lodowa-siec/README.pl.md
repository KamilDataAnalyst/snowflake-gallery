# Lodowa sieć

[English](README.md) | **Polski**

![Karta-okładka: płatek z tytułem oraz najważniejszymi liczbami](hero.svg)

## W skrócie

- **Autor:** [@dawidrcj](https://github.com/dawidrcj)
- **Cel:** Płatek miał wyglądać jak lodowa sieć. Gałązki z dużym kryształkiem odchylone szeroko na boki, tak żeby łączyły się w pierścienie wokół środka.
- **Podejście:** JOIN łączy gałązki z tabeli branches z ich kryształkami z tabeli crystals. CASE ustawia kąt 75° gałązkom z kryształkiem większym niż 3, a pozostałe zachowują swój kąt. Długość gałązek rośnie o 40%, kryształki są dwa razy większe, a ORDER BY length DESC sprawia, że najdłuższe gałązki wyrastają pierwsze.
- **Kluczowe techniki SQL:** JOIN, CASE, ORDER BY
- **Wszystkie techniki SQL:** SELECT · ORDER BY · CASE · JOIN
- **Kształt:** 6 ramion · gałązki na ramieniu: 6 · średni kąt 67° · kryształki: 6

## Ramię z bliska

![Jedno ramię płatka: każda gałązka to jeden wiersz wyniku zapytania](arm.svg)

Każda gałązka to jeden wiersz wyniku. Liczby pod ramieniem to `position`, czyli miejsce, w którym gałązka wyrasta.

## Jak czytać płatek

- Jedna gałązka = jeden wiersz wyniku, powtórzony na wszystkich 6 ramionach.
- Miejsce na ramieniu ← `position`
- Długość gałązki ← `b.length * 1.4`
- Kąt ← `CASE WHEN c.size > 3 THEN 75 ELSE b.angle END`
- Grubość ← `thickness`
- Kryształek na końcu ← `c.size * 2`

## Zapytanie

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

## Wynik

**Wynik i weryfikacja:** Zapytanie zwróciło 6 wierszy, każdy z kompletem pięciu kolumn liczbowych, bez NULL. position: od 16 do 84, length: od 12.6 do 56, angle: od 49° do 75°. Kryształki na końcach gałązek: 6.

<details>
<summary>Pokaż tabelę wyniku (wiersze: 6)</summary>

| position | length | angle | thickness | size |
| --- | --- | --- | --- | --- |
| 44 | 56 | 75 | 2.5 | 12 |
| 26 | 37.8 | 75 | 2 | 10 |
| 53 | 37.8 | 75 | 2 | 8 |
| 16 | 29.4 | 55 | 1.5 | 6 |
| 74 | 25.2 | 75 | 1.5 | 10 |
| 84 | 12.6 | 49 | 1 | 4 |

</details>

## Dane wejściowe

Trzy tabele kryształu, z których wyrósł ten płatek. Każda osoba w Kodzie Śniegu dostaje lekko inne wartości, dlatego każdy płatek ma własną kopię.

<details>
<summary>crystal (wiersze: 14)</summary>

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
<summary>branches (wiersze: 8)</summary>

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

Strona z interaktywnym płatkiem: https://olgamironczuk.pl/projekty/kod-sniegu/dawidrcj/lodowa-siec

---

Wyhodowany w [Kodzie Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/) dla galerii [Snow Code Collective](https://github.com/snow-code-collective/snowflake-gallery).
