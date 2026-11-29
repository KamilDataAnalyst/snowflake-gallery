# Adding your flake

**English** | [Polski](CONTRIBUTING.pl.md)

Thanks for joining the collective. One person, one folder, up to 3 flakes.
Each flake has its own folder inside yours, named after its title. Want to replace one? Send another pull request with the same flake folder. The old version stays in the commit history.

## 1. Prepare the files

In Kod Śniegu, describe your flake, enter your GitHub login and click **📦 GitHub package**.
Unzip the package. Inside is a ready folder named after your login, with your flake's folder in it. The flake folder contains:

- `README.md` and `README.pl.md`: title, idea, SQL decision, legend and the result table, in English and Polish
- `hero.svg`: a cover card with the title and key numbers
- `flake.svg`: your snowflake
- `arm.svg`: one arm up close
- `flake.sql`: your query
- `data.sql`: the input tables your flake was grown from

You can edit the README before uploading. English is preferred, Polish is fine too.

## 2. Open a pull request

1. Click **Fork** at the top of this page, then **Create fork**.
2. In your fork, open `flakes/` and click **Add file → Upload files**.
3. Drag your whole folder there (not single files), so the path is `flakes/<your-login>/<flake-name>/`.
4. Click **Commit changes**, then **Contribute → Open pull request**.
5. Click **Create pull request**. There is nothing to fill in: your README already describes the flake. You can add a few words of your own if you like.

## What I check before merging

- The query gives the same result on `data.sql`.
- The snowflake matches the query.
- The folder contains only the files from the package.
- You have no more than 3 flakes.
- Nothing offensive in the title or description.

If something needs a fix, I'll leave a comment on your pull request.
