# Snow Code Collective

[English](README.md) | **Polski**

Wspólny projekt SQL. Każde zapytanie wyhodowuje inny płatek śniegu.

Każdy płatek w tej galerii zaczął się od jednego `SELECT`-a napisanego w [Kodzie Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/).
Każdy wiersz wyniku staje się jedną gałązką, więc kształt płatka to kształt danych.
Bez rysowania, tylko SQL.

## Galeria

<!-- gallery:start -->
### Najnowszy płatek

<a href="flakes/Waderlla/README.pl.md"><img src="flakes/Waderlla/hero.svg" width="760" alt="Gwiaździsty dendryt"></a>

### Wszystkie płatki (1)

<table>
<tr><td align="center" valign="top" width="25%"><a href="flakes/Waderlla/README.pl.md"><img src="flakes/Waderlla/flake.svg" width="160" alt="Gwiaździsty dendryt"></a><br><b>Gwiaździsty dendryt</b><br><a href="https://github.com/Waderlla">@Waderlla</a></td></tr>
</table>
<!-- gallery:end -->

Galeria aktualizuje się sama po każdym przyjętym Pull Requeście.

## Jak to działa

1. Zbuduj płatek w Kodzie Śniegu i pobierz paczkę na GitHub.
2. Zrób fork tego repozytorium.
3. Dodaj swój folder: `flakes/<twój-login-github>/`.
4. Otwórz Pull Request. Sprawdzam każdy płatek i dołączam go do galerii.

Szczegóły są w [CONTRIBUTING.pl.md](CONTRIBUTING.pl.md).

## Układ repozytorium

```
flakes/
  <login-github>/
    README.md      tytuł, pomysł, decyzja w SQL, legenda oraz tabela wyniku (po angielsku)
    README.pl.md   to samo po polsku
    hero.svg       karta-okładka z tytułem oraz najważniejszymi liczbami
    flake.svg      płatek
    arm.svg        jedno ramię z bliska: każda gałązka to jeden wiersz wyniku
    flake.sql      zapytanie
    data.sql       tabele wejściowe, z których wyrósł płatek
```

## Tabele wejściowe

Każdy płatek wyrasta z trzech małych tabel:

| Tabela | Kolumny |
|---|---|
| `crystal` | `id`, `part`, `type`, `position`, `length`, `angle`, `thickness`, `size` |
| `branches` | `branch_id`, `position`, `length`, `angle` |
| `crystals` | `branch_id`, `size`, `thickness` |

Każda osoba w Kodzie Śniegu dostaje lekko inne wartości, dlatego folder każdego płatka ma własny `data.sql`.

Każdy płatek należy do osoby, która go stworzyła.
