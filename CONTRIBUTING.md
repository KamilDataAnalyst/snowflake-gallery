# Adding your flake

Thanks for joining the collective. One person, one flake per year.

## 1. Prepare the files

Download the portfolio package from Kod Śniegu and unzip it. You need three files in a new folder named after your GitHub login:

| From the package | In this repository |
|---|---|
| `zapytanie.sql` | `flake.sql` |
| `platek.svg` | `flake.svg` |
| (write it yourself) | `README.md` |

Your `README.md` should look like this:

```markdown
# Title of your flake

![Snowflake](flake.svg)

**Idea:** What shape were you going for?

**SQL decision:** Which part of the query made that shape happen?
```

Two short sentences are enough. English is preferred, Polish is fine too.

## 2. Open a pull request

1. Click **Fork** at the top of this page.
2. In your fork, go to `flakes/<year>/` and click **Add file → Upload files**.
3. Drop your folder there, so the path is `flakes/<year>/<your-login>/`.
4. Commit the files, then click **Contribute → Open pull request**.

## What I check before merging

- The query runs in Kod Śniegu on the standard crystal tables.
- The SVG matches the query.
- The folder contains only your three files.
- Nothing offensive in the title or description.

If something needs a fix, I'll leave a comment on your pull request.
