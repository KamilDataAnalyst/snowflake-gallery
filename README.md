# Snow Code Collective

**English** | [Polski](README.pl.md)

A community SQL project. Every query grows a unique snowflake.

Each flake in this gallery started as a single `SELECT` written in [Kod Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/).
Every row of the result becomes one branch, so the shape of the flake is the shape of the data.
No drawing, only SQL.

## Gallery

| Flake | Author | Year |
|---|---|---|
| [Starry dendrite](flakes/2026/Waderlla/) | [@Waderlla](https://github.com/Waderlla) | 2026 |

## How it works

1. Build your flake in Kod Śniegu and download the GitHub package.
2. Fork this repository.
3. Add your folder: `flakes/<year>/<your-github-login>/`.
4. Open a pull request. I review every flake and merge it into the gallery.

The details are in [CONTRIBUTING.md](CONTRIBUTING.md).

## Repository layout

```
flakes/
  2026/
    <github-login>/
      flake.sql   the query
      flake.svg   the snowflake it draws
      README.md   title, idea and the SQL decision behind it
```

Each flake belongs to its author.
