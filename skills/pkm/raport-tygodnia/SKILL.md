---
name: raport-tygodnia
description: Raport z bieżącego tygodnia treningowego (Ironman) – ZAWSZE od ostatniego poniedziałku do niedzieli, dane do dziś. Przenosi dopiski z siłowni do Dziennika, podsumowuje treningi (plan vs wykonanie), nowe rekordy, kroki, formę, regenerację i żywienie, a w niedzielę zamyka tydzień. Użyj przy „zrób raport z tygodnia”, „podsumuj tydzień”, „jak mi idzie w tym tygodniu”, „raport treningowy”.
---

# Raport tygodnia treningowego

Karol pyta np. „zrób raport z tygodnia” albo „podsumuj tydzień”. Skill najpierw porządkuje dane (zaległe tygodnie, dopiski
z siłowni), potem zbiera dane z planu w Obsidianie, intervals.icu (aktywności z Garmina i MyWhoosh, TSS, forma) i Garmin
Connect (kroki, sen, HRV, gotowość), podsumowuje je w czacie, a w niedzielę zamyka tydzień.

Ścieżki (względem `/Volumes/workspace/zurekarol/obsidian/pkm/2.Areas/3-H-Training/Full IRON MAN`):
- notatki tygodni: `Tygodnie/IM Txx RRRR-MM-DD.md`, zamknięte w `Tygodnie/done/`,
- Dziennik siłowni: **najnowszy** plik `Dziennik *.md` (teraz `Dziennik 2026-2027.md`) – jeden plik = jeden cykl,
- raporty: `Raporty/`.

## Zakres – zawsze ten sam

**Poniedziałek bieżącego tygodnia → niedziela, dane do dziś** (strefa Europe/Warsaw).
- W poniedziałek raport obejmuje tylko poniedziałek, w środę pn–śr, w niedzielę cały tydzień.
- **Nie zmieniaj zakresu**, nawet jeśli prośba brzmi „ostatnie 7 dni” albo „od czwartku”. Jeśli Karol wyraźnie chce
  inny tydzień, powiedz, że ten skill robi tylko bieżący tydzień (pn–nd), a zamknięte tygodnie mają podsumowanie
  w notatce w `Tygodnie/done/`.
- Dni po dzisiejszym to „jeszcze przed Tobą”, a nie zaległości.

## Krok 0. Zamknij zaległe tygodnie

Tydzień zamyka **tylko ten skill** (automatyczne zamykanie przez launchd jest wyłączone, żeby dopiski z siłowni nie
przepadły przed przeniesieniem do Dziennika).

Jeśli w `Tygodnie/` (poza `done/`) jest notatka tygodnia, który już się skończył (niedziela < dziś):
1. przenieś jego dopiski z siłowni (Krok 1),
2. zamknij go: `k9-tri close-week --week <N>` (N z nazwy pliku, np. `IM T04 …` → `4`).

## Krok 1. Przenieś dopiski z siłowni do Dziennika

**Dopiski** to luźne linie, które Karol pisze pod treningiem siłowym w notatce tygodnia, np.:
```
- [x] **Siłownia** · Rano – Siłownia A – … 📅 2026-11-24
	- Siady 50, 3 8x70
	- rdl 3 10x70
	- pocisganienia 6 6 3
```

Dla każdego treningu siłowego z bieżącego tygodnia (albo z zamykanego w Kroku 0), który ma dopiski:

1. **Pomiń**, jeśli jego data jest już w tabeli w Dzienniku (ponowny raport w tym samym tygodniu nic nie dubluje).
2. **Sekcja** w Dzienniku wg nazwy treningu: „Siłownia A” → `## Siłownia A`, „Siłownia B” → `## Siłownia B`,
   „Siłownia C” → `## Siłownia C – góra ciała`, trening ad-hoc → `## Siłownia ad-hoc` (lista, jak istniejące wpisy).
3. **Ćwiczenie → kolumna**: mapuj skróty i literówki na istniejące kolumny („siady” → *Przysiad tylny*,
   „martwy” → *Martwy ciąg*, „pocisganienia” → *Podciąganie*, „wioslownaie” → *Wiosłowanie hantlą*).
   Ćwiczenie, którego nie ma w tabeli → **nowa kolumna** przed *Uwagi* (w starszych wierszach `–`) – zgodnie z zasadą
   Dziennika „nowe ćwiczenie = nowa kolumna”. O nową kolumnę **zapytaj** (żeby nie powstały dwie nazwy jednego ćwiczenia).
4. **Zapis** jak w Dzienniku: `ciężar · serie×powtórzenia` (`/n` = na nogę), np. „3 8x70” → `70 · 3×8`;
   powtórzenia bez ciężaru → `6/6/3`. Serie rozgrzewkowe (np. „Siady 50”) → do *Uwagi* („rozgrzewka 50”).
   Ćwiczenie bez liczb → `–`.
5. **Nowy wiersz na dole tabeli**: `| 24.11 [[IM T04 2026-11-23\|T04]] | … |`.

**Jasne wpisy zapisuj od razu, bez pytania.** Pytaj tylko o to, czego nie da się jednoznacznie odczytać
(np. „wykroki 2 16 z 25kg na stronę” – 25 kg na rękę czy łącznie? 16 na nogę czy łącznie?) – wszystkie pytania naraz,
jedną wiadomością.

Nigdy nie zmieniaj: notatki tygodnia (dopiski zostają, gdzie są), linii **„Następnym razem”**, istniejących wierszy.

### Rekordy

Tabela `## Rekordy` w tym samym Dzienniku = rekordy **tego cyklu**. Po dopisaniu wierszy sprawdź każde ćwiczenie:
- **Z ciężarem:** rekord = **największy ciężar**, niezależnie od liczby powtórzeń. Większy ciężar niż w tabeli →
  nowy rekord (`70 kg × 8 | 2026-11-24`). **Ten sam ciężar** → bez zmian (zostaje data, kiedy podniósł go pierwszy raz).
- **Bez ciężaru** (pompki, podciąganie): rekord = **najwięcej powtórzeń w jednej serii** (`Pompki (seria) | 21`).
  Gdy pojawi się obciążenie (np. podciąganie +5 kg), od tej chwili rekord liczy się po ciężarze.
- Ćwiczenia, którego nie ma w tabeli → nowy wiersz (to też rekord cyklu).

## Krok 2. Zbierz dane

```bash
TZ=Europe/Warsaw date
k9-tri report --save 2>&1
```

- `k9-tri report` sam wylicza zakres pn–nd, pobiera dane i wypisuje Markdown. `--save` zapisuje kopię do
  `Raporty/RRRR-MM-DD – raport tygodnia Txx.md` (ponowne uruchomienie w tym samym tygodniu nadpisuje plik).
- Gdy `k9-tri` nie jest w PATH: `cd /Volumes/workspace/zurekarol/code/repos-my/k9-tri && uv run k9-tri report --save`.
- Gdy Garmin zgłasza MFA albo nie odpowiada: `k9-tri report --save --no-garmin` (bez kroków i snu – zaznacz to w raporcie).
- Gdy intervals.icu jest niedostępne, raport ma uwagę „intervals.icu niedostępne”. Powiedz o tym, nie zgaduj liczb.

Opcjonalnie, jeśli coś wymaga wyjaśnienia (np. dziwne tętno, rekord):
- szczegóły aktywności: narzędzie MCP `intervals-icu-mcp-server` → `get_activity`,
- sen/HRV z konkretnego dnia: `garmin-mcp-server` → `get_daily_wellness`,
- notatka tygodnia: pola `Wykonanie`, ręczne „Podsumowanie tygodnia”, linie 🍽️.

## Krok 3. Przeanalizuj

Z wyniku `k9-tri report` wyciągnij:
1. **Realizacja:** czas i TSS względem planu **do dziś** (nie całego tygodnia), ile sesji zrobione / odpuszczone / bez śladu.
2. **Rekordy** (sekcja 🏆): moc 5 s – 60 min, tempo biegu i pływania, najdłuższe sesje, największy TSS, rekordy z siłowni
   z tabeli „Rekordy” w Dzienniku (już po Kroku 1). „Pierwszy pomiar” to punkt odniesienia, a nie rekord – tak go opisz.
3. **Kroki** (Garmin): suma, średnia, najlepszy dzień.
4. **Forma:** CTL/ATL/TSB (TSB < −30 = ostrzeżenie), regeneracja: sen, HRV, tętno spoczynkowe, gotowość.
5. **Żywienie:** dni z wpisem, kcal vs cel, białko g/kg, węgle na długich sesjach.
6. **Uwagi** z raportu: nieodhaczone sesje, brak tętna, nieznane produkty itp.
7. **Do końca tygodnia:** co jeszcze zostało (sekcja ⏭️).

## Krok 4. Odpowiedź w czacie (po polsku, krótko)

Struktura:
1. **Jedno zdanie podsumowania** (np. „3 z 4 treningów do dziś, TSS 92% planu, nowy rekord 20 min”).
2. **Tabela realizacji** (plan / wykonanie / %) dla czasu, TSS i sesji, z rozbiciem na pływanie, rower, bieg i siłownię.
3. **🏆 Rekordy** – lista, a gdy ich brak, jedno zdanie.
4. **🏋️ Dziennik** – co trafiło do Dziennika w Kroku 1 (treningi, nowe kolumny, nowe rekordy) albo „bez nowych dopisków”.
5. **👣 Kroki** – suma i średnia w jednej linii.
6. **Forma i regeneracja** – 2–3 punkty z liczbami.
7. **Żywienie** – 1–2 punkty (lub „brak wpisów”).
8. **Na co uważać / co poprawić** – maks. 3 konkretne punkty, wynikające z danych (np. „odhacz środowy bieg – jest w intervals.icu”,
   „zwilż pasek HR – brak tętna w 2 jazdach”).
9. **Co jeszcze w tym tygodniu** – lista pozostałych treningów (jeśli są).
10. Ścieżka zapisanego pliku raportu.

## Krok 5. Niedziela: zamknij tydzień

Jeśli dziś jest niedziela (ostatni dzień tygodnia), po raporcie zamknij tydzień:
```bash
k9-tri close-week --week <N> --force
```
- **Wyjątek:** jeśli w notatce tygodnia są na dziś jeszcze nieodhaczone treningi (`- [ ]` z dzisiejszą datą),
  najpierw zapytaj: „Zamknąć tydzień teraz czy po treningu?”.
- Dopiski z tego tygodnia są już w Dzienniku (Krok 1), więc nic nie przepada.
- Jeśli raport jest robiony **po** niedzieli, tydzień zamyka Krok 0.

## Zasady

- Liczby tylko z danych – nic nie dopowiadaj. Brak danych = napisz „brak danych”.
- Skill **pisze tylko** do: Dziennika (Krok 1), pliku raportu w `Raporty/` oraz – przez `k9-tri close-week` – do
  zamykanego tygodnia. Notatek tygodnia i planu nie zmieniaj sam.
- Zalecenia dietetyczne/medyczne formułuj ostrożnie (orientacyjne, nie zastępują specjalisty).
