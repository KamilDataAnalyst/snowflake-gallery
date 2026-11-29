# Jak dodać swój płatek

[English](CONTRIBUTING.md) | **Polski**

Dziękuję, że dołączasz do kolektywu. Jedna osoba, jeden folder, do 3 płatków.
Każdy płatek ma własny folder w Twoim, nazwany od tytułu. Chcesz któryś zastąpić? Wyślij kolejny Pull Request z tym samym folderem płatka. Stara wersja zostanie w historii commitów.

## 1. Przygotuj pliki

W Kodzie Śniegu opisz swój płatek, wpisz swój login na GitHubie i kliknij **📦 Paczka na GitHub**.
Rozpakuj paczkę. W środku jest gotowy folder nazwany Twoim loginem, a w nim folder płatka. W folderze płatka są:

- `README.md` oraz `README.pl.md`: tytuł, pomysł, decyzja w SQL, legenda oraz tabela wyniku, po angielsku i po polsku
- `hero.svg`: karta-okładka z tytułem oraz najważniejszymi liczbami
- `flake.svg`: Twój płatek
- `arm.svg`: jedno ramię z bliska
- `flake.sql`: Twoje zapytanie
- `data.sql`: tabele wejściowe, z których wyrósł płatek

Przed wgraniem możesz poprawić README. Najlepiej po angielsku, ale polski też jest w porządku.

## 2. Otwórz Pull Request

1. Kliknij **Fork** na górze tej strony, a potem **Create fork**.
2. W swojej kopii otwórz `flakes/` i kliknij **Add file → Upload files**.
3. Przeciągnij tam cały folder (nie pojedyncze pliki), żeby ścieżka brzmiała `flakes/<twój-login>/<nazwa-płatka>/`.
4. Kliknij **Commit changes**, a potem **Contribute → Open pull request**.
5. Kliknij **Create pull request**. Nic nie musisz wpisywać: Twoje README już opisuje płatek. Jeśli chcesz, możesz dopisać kilka słów od siebie.

## Co sprawdzam przed dołączeniem

- Zapytanie daje ten sam wynik na danych z `data.sql`.
- Płatek pasuje do zapytania.
- W folderze są tylko pliki z paczki.
- Masz najwyżej 3 płatki.
- Tytuł oraz opis nie zawierają obraźliwych treści.

Jeśli coś będzie do poprawy, zostawię komentarz pod Twoim Pull Requestem.
