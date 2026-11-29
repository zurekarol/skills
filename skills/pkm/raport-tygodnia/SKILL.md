---
name: raport-tygodnia
description: Raport z bieżącego tygodnia treningowego (Ironman) – ZAWSZE od ostatniego poniedziałku do niedzieli, dane do dziś. Podsumowuje treningi (plan vs wykonanie), nowe rekordy, kroki, formę, regenerację i żywienie. Użyj przy „zrób raport z tygodnia”, „podsumuj tydzień”, „jak mi idzie w tym tygodniu”, „raport treningowy”.
---

# Raport tygodnia treningowego

Karol pyta np. „zrób raport z tygodnia” albo „podsumuj tydzień”. Raport zbiera dane z planu w Obsidianie, intervals.icu
(aktywności z Garmina i MyWhoosh, TSS, forma) i Garmin Connect (kroki, sen, HRV, gotowość), a potem podsumowuje je w czacie.

## Zakres – zawsze ten sam

**Poniedziałek bieżącego tygodnia → niedziela, dane do dziś** (strefa Europe/Warsaw).
- W poniedziałek raport obejmuje tylko poniedziałek, w środę pn–śr, w niedzielę cały tydzień.
- **Nie zmieniaj zakresu**, nawet jeśli prośba brzmi „ostatnie 7 dni” albo „od czwartku”. Jeśli Karol wyraźnie chce
  inny tydzień, powiedz, że ten skill robi tylko bieżący tydzień (pn–nd), a zamknięte tygodnie mają podsumowanie
  w notatce w `Tygodnie/done/`.
- Dni po dzisiejszym to „jeszcze przed Tobą”, a nie zaległości.

## Krok 1. Zbierz dane

```bash
TZ=Europe/Warsaw date
k9-tri report --save 2>&1
```

- `k9-tri report` sam wylicza zakres pn–nd, pobiera dane i wypisuje Markdown. `--save` zapisuje kopię do
  `Full IRON MAN/Raporty/RRRR-MM-DD – raport tygodnia Txx.md` (ponowne uruchomienie w tym samym tygodniu nadpisuje plik).
- Gdy `k9-tri` nie jest w PATH: `cd /Volumes/workspace/ai/k9-tri && uv run k9-tri report --save`.
- Gdy Garmin zgłasza MFA albo nie odpowiada: `k9-tri report --save --no-garmin` (bez kroków i snu – zaznacz to w raporcie).
- Gdy intervals.icu jest niedostępne, raport ma uwagę „intervals.icu niedostępne”. Powiedz o tym, nie zgaduj liczb.

Opcjonalnie, jeśli coś wymaga wyjaśnienia (np. dziwne tętno, rekord):
- szczegóły aktywności: narzędzie MCP `intervals-icu-mcp-server` → `get_activity`,
- sen/HRV z konkretnego dnia: `garmin-mcp-server` → `get_daily_wellness`,
- notatka tygodnia: `Full IRON MAN/Tygodnie/IM Txx RRRR-MM-DD.md` (pola `Wykonanie`, ręczne „Podsumowanie tygodnia”, linie 🍽️).

## Krok 2. Przeanalizuj

Z wyniku `k9-tri report` wyciągnij:
1. **Realizacja:** czas i TSS względem planu **do dziś** (nie całego tygodnia), ile sesji zrobione / odpuszczone / bez śladu.
2. **Rekordy** (sekcja 🏆): moc 5 s – 60 min, tempo biegu i pływania, najdłuższe sesje, największy TSS, rekordy z siłowni
   z `Dziennik 2026-2027.md` (tabela „Rekordy”). „Pierwszy pomiar” to punkt odniesienia, a nie rekord – tak go opisz.
3. **Kroki** (Garmin): suma, średnia, najlepszy dzień.
4. **Forma:** CTL/ATL/TSB (TSB < −30 = ostrzeżenie), regeneracja: sen, HRV, tętno spoczynkowe, gotowość.
5. **Żywienie:** dni z wpisem, kcal vs cel, białko g/kg, węgle na długich sesjach.
6. **Uwagi** z raportu: nieodhaczone sesje, brak tętna, nieznane produkty itp.
7. **Do końca tygodnia:** co jeszcze zostało (sekcja ⏭️).

## Krok 3. Odpowiedź w czacie (po polsku, krótko)

Struktura:
1. **Jedno zdanie podsumowania** (np. „3 z 4 treningów do dziś, TSS 92% planu, nowy rekord 20 min”).
2. **Tabela realizacji** (plan / wykonanie / %) dla czasu, TSS i sesji, z rozbiciem na pływanie, rower, bieg i siłownię.
3. **🏆 Rekordy** – lista, a gdy ich brak, jedno zdanie.
4. **👣 Kroki** – suma i średnia w jednej linii.
5. **Forma i regeneracja** – 2–3 punkty z liczbami.
6. **Żywienie** – 1–2 punkty (lub „brak wpisów”).
7. **Na co uważać / co poprawić** – maks. 3 konkretne punkty, wynikające z danych (np. „odhacz środowy bieg – jest w intervals.icu”,
   „zwilż pasek HR – brak tętna w 2 jazdach”).
8. **Co jeszcze w tym tygodniu** – lista pozostałych treningów (jeśli są).
9. Ścieżka zapisanego pliku raportu.

Zasady:
- Liczby tylko z danych – nic nie dopowiadaj. Brak danych = napisz „brak danych”.
- **Nie zmieniaj** notatek tygodnia ani planu (raport tylko czyta). Wyjątek: plik raportu w `Full IRON MAN/Raporty/`.
- Nie mieszaj z zamykaniem tygodnia: `k9-tri close-week` (launchd, pn 06:30) sam dopisuje podsumowanie do notatki
  zakończonego tygodnia i przenosi ją do `Tygodnie/done/`.
- Zalecenia dietetyczne/medyczne formułuj ostrożnie (orientacyjne, nie zastępują specjalisty).
