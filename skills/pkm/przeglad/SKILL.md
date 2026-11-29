---
name: przeglad
description: Prowadzi tygodniowy przegląd PKM w Obsidianie – porządki w Buckecie, książkach, nowych resources i projektach, propozycje zmian po kolei i notatka z przeglądu. Użyj przy „zrób przegląd”, „przegląd tygodnia”, „przegląd weekly”, „porządki w PKM”, „/przeglad weekly”. Nie do raportu z tygodnia treningowego (to raport-tygodnia).
---

# Przegląd PKM

Vault mówi, **co** sprawdzić; ten skill mówi, **jak** poprowadzić przegląd. Nigdy nie wpisuj tu checklisty na stałe –
czytaj ją z vaulta przy każdym uruchomieniu.

Root vaulta: `/Volumes/workspace/zurekarol/obsidian/pkm` (wszystkie ścieżki względem niego). Rozmowa i notatki po polsku.

## Tryby

Na razie istnieje tylko `weekly`. Jeśli Karol prosi o `daily` albo `monthly`, powiedz, że jeszcze ich nie ma, i zakończ.

## Krok 1. Przeczytaj spis

Otwórz `0.Review/_Przeglądy.md`. Każdy wiersz to jeden obszar, robiony **w kolejności z tabeli**. Dla każdego wiersza
z `Przegląd = weekly` przeczytaj podlinkowaną checklistę i zasady.

Linki `[[Nazwa]]` rozwiązuj jak Obsidian: znajdź `Nazwa.md` gdziekolwiek w vaulcie (część `#Nagłówek` wskazuje sekcję).
Jeśli link się nie rozwiązuje, zgłoś to i pomiń wiersz – nie zgaduj zasad.

Wierszy z `Kto = ręcznie` nie sprawdzasz: zbierz ich punkty z checklisty do sekcji „Do zrobienia ręcznie” (Krok 4).

## Krok 2. Raport

Sprawdź każdy wiersz `agent` wg jego checklisty i zasad, a potem pokaż **jeden raport** dla wszystkich obszarów, zanim
cokolwiek zmienisz. Dla każdego obszaru: co znalazłeś i co łamie zasady. Przydatne fakty:

- **Bucket**: każda pozycja z `0.Inbox/Bucket.md` i gdzie powinna trafić wg drzewka decyzji z `RULES`
  (projekt → obszar → resource → archiwum → wyrzuć).
- **Książki**: każda notatka w `2.Areas/4-L-Książki/` z `type: book` (pomiń pliki zaczynające się od `_`). Policz
  `status` względem limitów; zgłoś statusy, których zasady nie znają, puste statusy i książki `done` z pustą sekcją
  *Najważniejsze wnioski*.
- **Resources**: pliki w `3.Resources/` zmienione w ostatnich 7 dniach (`find 3.Resources -name '*.md' -mtime -7`).
  Dla każdego: czy jest w dobrym miejscu (PARA)? czy wymaga distill?
- **Projekty**: każdy `1.Projects/*/_Projekt.md`. Zgłoś folder projektu bez `_Projekt.md`, brak `state` / celu / `end` /
  zadań, więcej projektów `active` niż limit oraz projekty, które **stoją**: `state: active` i żaden plik w folderze
  nie zmienił się od 14 dni (`find <folder> -mtime -14` nic nie zwraca) albo minęła data `end`.

## Krok 3. Propozycje zmian, po jednej

Przejdź przez problemy z raportu po kolei. Dla każdego zaproponuj **jedną konkretną zmianę** i zastosuj ją dopiero po
„tak”. Karol może też powiedzieć nie, pomiń albo poprosić o coś innego.

Twarde zasady:
- **Nigdy nic nie kasuj** – ani plików, ani tekstu. „Wyrzuć” = przenieś do odpowiedniego folderu w `4.Archive/`.
- Nie nadpisuj istniejących plików; w razie kolizji przenieś pod nową nazwą.
- Pozycję z Bucketu usuń z `Bucket.md` dopiero wtedy, gdy jest już zapisana w nowym miejscu.

Dla projektu, który **stoi**: przeczytaj wszystkie notatki z jego folderu i zaproponuj **1–3 następne kroki**, każdy
na maks. 30 minut i na tyle konkretny, żeby dało się zacząć bez myślenia. Karol wybiera jeden (trafia na górę *Zadań*
w `_Projekt.md` jako `- [ ]`) albo zmienia `state` na `paused` / `waiting` (zapytaj, na co czeka → `waiting_for`).

## Krok 4. Zapisz notatkę tygodniową

Zapisz `0.Review/Tygodniowe/<tydzień ISO>.md` (`date +%G-W%V`, np. `2026-W48.md`; utwórz folder, jeśli go nie ma).
Jeśli plik już istnieje, dopisz nową sekcję z godziną zamiast nadpisywać.

```markdown
---
type: review
week: 2026-W48
created: 2026-11-29
---

# Przegląd 2026-W48

## Wynik
<dla każdego obszaru 1–3 linie: stan i co zostało>

## Zmiany
- <każda zmiana zastosowana w Kroku 3>

## Do zrobienia ręcznie
- [ ] <każdy punkt z wierszy Kto = ręcznie>
```

Jeśli istnieje notatka z poprzedniego tygodnia, porównaj z nią w *Wynik* (np. „Bucket: 6 → 0”).

Na koniec w czacie: 2–3 zdania podsumowania i ścieżka do notatki.
