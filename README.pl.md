# Snow Code Collective

[English](README.md) | **Polski**

Wspólny projekt SQL. Każde zapytanie wyhodowuje inny płatek śniegu.

Każdy płatek w tej galerii zaczął się od jednego `SELECT`-a napisanego w [Kodzie Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/).
Każdy wiersz wyniku staje się jedną gałązką, więc kształt płatka to kształt danych.
Bez rysowania, tylko SQL.

## Galeria

| Płatek | Autor | Rok |
|---|---|---|
| [Starry dendrite](flakes/2026/Waderlla/) | [@Waderlla](https://github.com/Waderlla) | 2026 |

## Jak to działa

1. Zbuduj płatek w Kodzie Śniegu i pobierz paczkę na GitHub.
2. Zrób fork tego repozytorium.
3. Dodaj swój folder: `flakes/<rok>/<twój-login-github>/`.
4. Otwórz Pull Request. Sprawdzam każdy płatek i dołączam go do galerii.

Szczegóły są w [CONTRIBUTING.pl.md](CONTRIBUTING.pl.md).

## Układ repozytorium

```
flakes/
  2026/
    <login-github>/
      flake.sql   zapytanie
      flake.svg   płatek, który z niego powstał
      README.md   tytuł, pomysł oraz decyzja w SQL
```

Każdy płatek należy do osoby, która go stworzyła.
