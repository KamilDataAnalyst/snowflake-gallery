# Adding your flake

**English** | [Polski](CONTRIBUTING.pl.md)

Thanks for joining the collective. One person, one flake per year.

## 1. Prepare the files

In Kod Śniegu, describe your flake and click **📦 Paczka na GitHub**.
Unzip the package into a folder named after your GitHub login. It contains:

- `README.md`: title, idea and the SQL decision behind your flake
- `flake.sql`: your query
- `flake.svg`: the snowflake it draws

You can edit the README before uploading. English is preferred, Polish is fine too.

## 2. Open a pull request

1. Click **Fork** at the top of this page, then **Create fork**.
2. In your fork, open `flakes/<year>/` and click **Add file → Upload files**.
3. Drag your whole folder there (not single files), so the path is `flakes/<year>/<your-login>/`.
4. Click **Commit changes**, then **Contribute → Open pull request**.
5. Fill in the template and click **Create pull request**.

## What I check before merging

- The query runs in Kod Śniegu on the standard crystal tables.
- The SVG matches the query.
- The folder contains only your three files.
- Nothing offensive in the title or description.

If something needs a fix, I'll leave a comment on your pull request.
