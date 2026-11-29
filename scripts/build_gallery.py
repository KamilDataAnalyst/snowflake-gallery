"""Rebuild the snowflake gallery sections in the README files.

Every flake lives in flakes/<github-login>/<flake-name>/. The script lists them
newest first and rewrites the part between <!-- gallery:start --> and
<!-- gallery:end -->.
"""
import html
import os
import re
import subprocess

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FLAKES = os.path.join(ROOT, 'flakes')
START, END = '<!-- gallery:start -->', '<!-- gallery:end -->'
LOGIN = re.compile(r'^[A-Za-z0-9](?:[A-Za-z0-9]|-(?=[A-Za-z0-9])){0,38}$')
SLUG = re.compile(r'^[a-z0-9][a-z0-9-]{0,59}$')
COLUMNS = 4

TEXT = {
    'en': {
        'newest': 'Newest flake',
        'all': lambda n: f'All flakes ({n})',
        'some': lambda shown, n: f'Newest flakes ({shown} of {n})',
        'more': lambda n: f'See all {n} flakes in the [flakes](flakes/) folder.',
        'empty': 'No flakes yet. Yours can be the first one.',
        'untitled': 'Untitled snowflake',
    },
    'pl': {
        'newest': 'Najnowszy płatek',
        'all': lambda n: f'Wszystkie płatki ({n})',
        'some': lambda shown, n: f'Najnowsze płatki ({shown} z {n})',
        'more': lambda n: f'Wszystkie płatki ({n}) są w folderze [flakes](flakes/).',
        'empty': 'Nie ma jeszcze płatków. Twój może być pierwszy.',
        'untitled': 'Płatek bez tytułu',
    },
}


def added_at(path):
    try:
        out = subprocess.run(['git', 'log', '--diff-filter=A', '--format=%ct', '--', path],
                             cwd=ROOT, capture_output=True, text=True, check=True).stdout.split()
        return int(out[-1]) if out else 0
    except (OSError, subprocess.CalledProcessError):
        return 0


def read_title(folder, name, fallback):
    try:
        with open(os.path.join(folder, name), encoding='utf-8') as f:
            first = f.readline().strip()
    except OSError:
        return fallback
    return first[2:].strip() if first.startswith('# ') else fallback


def collect():
    flakes = []
    for login in sorted(os.listdir(FLAKES)):
        author = os.path.join(FLAKES, login)
        if not os.path.isdir(author) or not LOGIN.match(login):
            continue
        for name in sorted(os.listdir(author)):
            folder = os.path.join(author, name)
            if not os.path.isdir(folder) or not SLUG.match(name) or not os.path.isfile(os.path.join(folder, 'flake.svg')):
                continue
            title_en = read_title(folder, 'README.md', TEXT['en']['untitled'])
            flakes.append({
                'login': login,
                'path': f'{login}/{name}',
                'added': added_at(f'flakes/{login}/{name}'),
                'hero': os.path.isfile(os.path.join(folder, 'hero.svg')),
                'title': {'en': title_en, 'pl': read_title(folder, 'README.pl.md', title_en)},
            })
    return sorted(flakes, key=lambda f: (-f['added'], f['path'].lower()))


def card(flake, prefix, lang):
    login, path = flake['login'], flake['path']
    en, pl = html.escape(flake['title']['en']), html.escape(flake['title']['pl'])
    readme = 'README.pl.md' if lang == 'pl' else ''
    subtitle = f'<br><sub>{pl}</sub>' if pl != en else ''
    return (f'<td align="center" valign="top" width="25%">'
            f'<a href="{prefix}{path}/{readme}"><img src="{prefix}{path}/flake.svg" width="160" alt="{en}"></a><br>'
            f'<b>{en}</b>{subtitle}<br><a href="https://github.com/{login}">@{login}</a></td>')


def grid(flakes, prefix, lang):
    rows = []
    for i in range(0, len(flakes), COLUMNS):
        cells = ''.join(card(f, prefix, lang) for f in flakes[i:i + COLUMNS])
        rows.append(f'<tr>{cells}</tr>')
    return '<table>\n' + '\n'.join(rows) + '\n</table>'


def section(flakes, prefix, langs, limit=None):
    if not flakes:
        return '\n\n'.join(TEXT[l]['empty'] for l in langs)
    lang = langs[0]
    T = TEXT[lang]
    heading = lambda key, *args: ' · '.join(TEXT[l][key](*args) if args else TEXT[l][key] for l in langs)
    newest = flakes[0]
    parts = []
    if newest['hero']:
        link = f"{prefix}{newest['path']}/{'README.pl.md' if lang == 'pl' else ''}"
        parts += [f'### {heading("newest")}', '',
                  f'<a href="{link}"><img src="{prefix}{newest["path"]}/hero.svg" width="760" '
                  f'alt="{html.escape(newest["title"][lang])}"></a>', '']
    shown = flakes[:limit] if limit else flakes
    title = heading('some', len(shown), len(flakes)) if len(shown) < len(flakes) else heading('all', len(flakes))
    parts += [f'### {title}', '', grid(shown, prefix, lang), '']
    if len(shown) < len(flakes):
        parts.append(T['more'](len(flakes)))
    return '\n'.join(parts).strip()


def replace(path, content):
    with open(path, encoding='utf-8') as f:
        text = f.read()
    if START not in text or END not in text:
        raise SystemExit(f'{path}: gallery markers not found')
    head, rest = text.split(START, 1)
    _, tail = rest.split(END, 1)
    new = f'{head}{START}\n{content}\n{END}{tail}'
    if new != text:
        with open(path, 'w', encoding='utf-8', newline='\n') as f:
            f.write(new)
        print(f'updated {os.path.relpath(path, ROOT)}')


def main():
    flakes = collect()
    replace(os.path.join(FLAKES, 'README.md'), section(flakes, '', ['en', 'pl']))
    replace(os.path.join(ROOT, 'README.md'), section(flakes, 'flakes/', ['en'], limit=8))
    replace(os.path.join(ROOT, 'README.pl.md'), section(flakes, 'flakes/', ['pl'], limit=8))


if __name__ == '__main__':
    main()
