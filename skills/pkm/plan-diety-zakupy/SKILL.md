---
name: plan-diety-zakupy
description: Plan diety (posiłki) i lista zakupów na kolejne dni (domyślnie 2–3) z bazy przepisów w folderze Dietetyka, dopasowany do treningów z planu Ironman (dni lekkie/ciężkie). Użyj przy „zrób plan diety / przepisy / listę zakupów na N dni / na kolejne dni”.
---

# Plan diety + lista zakupów

Karol mówi krótko, np. „zrób przepisy na dwa dni” albo „lista zakupów na 3 dni, chcę tortillę z hummusem”. Ten skill robi resztę: ustala daty, archiwizuje stare plany, układa nowy plan z bazy przepisów i zapisuje go w folderze `Plan i lista zakupów/`.

## Folder roboczy

Ścieżka na Macu (Obsidian):

```bash
DIET="/Volumes/workspace/zurekarol/obsidian/pkm/2.Areas/3-H-Dietetyka"
```

- **Goose / terminal na Macu:** używaj tej ścieżki bezpośrednio.
- **Claude (Cowork):** folder jest zamontowany w `device_bash` jako `$HOME/mnt/3-H-Dietetyka`. Ustaw `DIET` na tę ścieżkę. Jeśli się nie zgadza, sprawdź `ls $HOME/mnt/`.

Każde polecenie poniżej zaczynaj od ustawienia `DIET`, bo każde wywołanie shella startuje od nowa. Wszystko to pliki tekstowe: czytaj je i edytuj na miejscu.

| Plik | Rola |
|---|---|
| `agent/Baza przepisów.md` | **Jedyne źródło przepisów**: makro, składniki z działem sklepu, indeks składników, bloki, typowe opakowania |
| `agent/Instrukcja.md` | Zasady planowania i listy zakupów |
| `Moje zasady diety.md` | Zasady użytkownika. Mają pierwszeństwo przed wszystkim innym |
| `Przepisy/śniadania.md`, `Przepisy/obiady.md` | Nagłówki `#`, po których wykrywasz nowe przepisy |
| `Plan i lista zakupów/` | Aktualne plany (`RRRR-MM-DD – plan N dni.md`) |
| `Plan i lista zakupów/Archiwum/` | Plany po dacie |

**Nie skanuj obrazków przepisów.** Obrazek z `Przepisy/Attachments` czytasz tylko wtedy, gdy w `Przepisy/*.md` jest nagłówek, którego nie ma w bazie. Wtedy przepisz go do bazy z kolejnym ID (S13…, O18…) i zaktualizuj indeks składników.

## Krok 1. Zapytaj o dni

Zapytaj o daty, chyba że wynikają wprost z prośby („dziś i jutro”, „od soboty”). Jeśli masz narzędzie do pytań z opcjami (np. `AskUserQuestion`), użyj go. Jeśli nie, zapytaj zwykłą wiadomością. Liczbę dni bierz z prośby (domyślnie 2).

- Pytanie: „Na które dni zrobić plan?”
- Opcje (z konkretnymi datami i dniami tygodnia, strefa Europe/Warsaw):
  - „Dziś + jutro (DD.MM–DD.MM)”
  - „Jutro + pojutrze (DD.MM–DD.MM)”
  - „Od poniedziałku (DD.MM–DD.MM)”
- Przy okazji zapytaj o życzenia: brak, konkretne danie, „bez ryby”, „bez piekarnika”.

Jeśli plan zaczyna się dziś, sprawdź godzinę (`TZ=Europe/Warsaw date`):

- po 10:00 i przed 13:00: zapytaj, czy śniadanie już było (albo zaplanuj je i zaznacz, że jest opcjonalne);
- po 13:00: dziś planuj tylko obiad i kolację.

## Krok 2. Sprawdź pliki i zarchiwizuj stare plany

```bash
DIET="/Volumes/workspace/zurekarol/obsidian/pkm/2.Areas/3-H-Dietetyka"
cd "$DIET" && TZ=Europe/Warsaw date && ls -la . agent "Plan i lista zakupów" && grep -c '^# ' Przepisy/śniadania.md Przepisy/obiady.md && grep '^liczba_przepisow' "agent/Baza przepisów.md"
```

- Jeśli `Moje zasady diety.md` jest nowszy niż data `zasady_uzytkownika_sprawdzone` w `agent/Instrukcja.md`, przeczytaj go, zastosuj zmiany i zaktualizuj instrukcję.
- Jeśli liczba nagłówków różni się od liczby przepisów w bazie, dodaj nowe przepisy (patrz wyżej).

Archiwizacja: plan jest „po dacie”, gdy jego data `do:` (z frontmattera, a gdy jej brak, to data z nazwy + N−1 dni) jest wcześniejsza niż dzisiaj. Takie pliki przenieś do `Plan i lista zakupów/Archiwum/`. Nie nadpisuj plików, nie kasuj niczego.

```bash
DIET="/Volumes/workspace/zurekarol/obsidian/pkm/2.Areas/3-H-Dietetyka"
cd "$DIET/Plan i lista zakupów" && mkdir -p Archiwum && python3 - <<'EOF'
import re, os, glob, datetime
from zoneinfo import ZoneInfo
today = datetime.datetime.now(ZoneInfo('Europe/Warsaw')).date()
for f in sorted(glob.glob('*.md')):
    txt = open(f, encoding='utf-8').read()
    m = re.search(r'^do:\s*(\d{4}-\d{2}-\d{2})', txt, re.M)
    if m:
        end = datetime.date.fromisoformat(m.group(1))
    else:
        m = re.match(r'(\d{4}-\d{2}-\d{2}) – plan (\d+) dni', f)
        if not m:
            print('NIEZNANY FORMAT:', f); continue
        end = datetime.date.fromisoformat(m.group(1)) + datetime.timedelta(days=int(m.group(2)) - 1)
    if end < today:
        dst = os.path.join('Archiwum', f)
        if os.path.exists(dst):
            print('POMINIĘTO, już jest w archiwum:', f); continue
        os.rename(f, dst); print('ARCHIWUM:', f)
    else:
        print('AKTUALNY:', f, 'do', end)
EOF
```

Jeśli któryś AKTUALNY plan obejmuje dni nowego planu, zapytaj, czy go zastąpić (wtedy przenieś go do archiwum), czy zaplanować tylko brakujące dni.

Ostatnie 1–2 plany (także z archiwum) przejrzyj tylko po to, żeby nie powtarzać tych samych obiadów.

## Krok 2b. Sprawdź treningi w te dni

Dieta zależy od obciążenia treningowego. Dla każdego dnia planu sprawdź treningi i typ dnia:

```bash
TRAIN="/Volumes/workspace/zurekarol/obsidian/pkm/2.Areas/3-H-Training"
k9-tri food --help >/dev/null 2>&1 && echo "k9-tri OK"
# typ dnia, TSS i cele kcal/białko/węgle – po jednym wierszu na dzień tygodnia planu:
cd /Volumes/workspace/ai/k9-tri && uv run python -c "
import datetime as dt
from k9_tri.config import load_config; from k9_tri.vault import Vault; from k9_tri.nutrition import build_days
v=Vault(load_config()); today=dt.date.today()
for w in v.weeks:
    for d in build_days(v,[w],[],v.cfg.default_weight,today):
        if today <= d.date <= today+dt.timedelta(days=7):
            t=d.target; print(d.date, t.day_type, int(t.tss), 'kcal', int(t.kcal), 'W', int(t.carbs[0]), '-', int(t.carbs[1]), 'B>=', int(t.protein[0]), '|', '; '.join(f'{s.sport_raw}: {s.title} ({s.minutes or 0} min)' for s in d.sessions))
"
```

Jeśli `k9-tri` nie działa, przeczytaj sekcje dni w `$TRAIN/Full IRON MAN/Tygodnie/IM Txx *.md` (sesje z TSS: `plan ~N TSS`) i sam przypisz typ dnia: **lekki** TSS < 60 · **średni** 60–150 · **ciężki** > 150.

Jak to wpływa na plan:
- **lekki dzień** – standard 3×~800 kcal (lekki deficyt do celu wagi),
- **średni** – do obiadu/kolacji większa porcja węgli (ryż/makaron +30–50 g suchego na porcję) albo przekąska węglowa po treningu,
- **ciężki** (długi rower, zakładka) – bez deficytu: + posiłek regeneracyjny po treningu (np. skyr + banan + wafle ryżowe) i węgle w obu porcjach obiadu; dopisz do listy zakupów **jedzenie na trening** z `agent/Produkty – dodatki.md` (żele, izotonik, banany) wg celu g/h z `Moje zasady diety.md`,
- trening rano poza oknem 10–18 → zaplanuj posiłek regeneracyjny (nie łamie okna).

Nie wypełniaj linii `- 🍽️ Jedzenie:` w notatkach tygodnia – to dziennik tego, co **zjedzone**. W odpowiedzi możesz podać gotowy wpis do skopiowania, np. `[jem:: S2, O12, O12] [extra:: banan, zel×2]`.

## Krok 3. Ułóż plan

Przeczytaj `agent/Baza przepisów.md` (całą) i `agent/Instrukcja.md`.

Zasady:

1. Okno żywieniowe 10:00–18:00: śniadanie 10:00, obiad 13:00, kolacja 18:00. Kolacja to druga porcja obiadu, więc **obiad zawsze ×2**.
2. Około 800 kcal na posiłek (licz `kcal*` bez tłuszczu), dużo białka (preferuj 🟢, na dzień celuj w ≥150 g), warzywa to ½ objętości posiłku.
3. **Jak najkrótsza lista zakupów**: korzystaj z indeksu składników i „bloków” w bazie, dobieraj dania ze wspólnymi produktami, dopasuj ilości do opakowań (np. 6 tortilli = 4 + 2).
4. Nie powtarzaj obiadu dzień po dniu ani obiadów z poprzedniego planu.
5. Życzenie użytkownika (konkretne danie) to punkt stały, resztę dobierz wokół niego.
6. Uwagi z bazy stosuj od razu: O13 tylko z dodatkiem białka; O14/O15/O16 dobij kcal zgodnie z notką; w O5/O9/O10 dołóż warzyw.
7. Wolno robić drobne zamiany, które skracają listę (np. miks sałat zamiast rukoli, skyr zamiast jogurtu). Zapisz je w planie.

## Krok 4. Lista zakupów

- Zsumuj ilości ze wszystkich posiłków (obiady ×2) i zaokrąglij do opakowań z sekcji „Typowe opakowania”.
- Grupuj według działów sklepu, w tej kolejności: 1. Warzywa i owoce · 2. Pieczywo · 3. Nabiał i jaja · 4. Ryby (chłodnia) · 5. Wege (chłodnia) · 6. Sypkie · 7. Konserwy i słoiki · 8. Mrożonki · 9. Słodycze i ciastka · 10. Zdrowa żywność i bakalie. Puste działy pomijaj.
- **Nigdy na liście:** masło, olej (też sezamowy), oliwa, ocet, sól, pieprz, przyprawy.
- **„Sprawdź w domu”:** sypkie (ryż, makaron, kasza, mąka), proszek do pieczenia, erytrol, sos sojowy, bulion, sezam, majonez, musztarda, jajka w małej ilości.
- Przy każdej pozycji podaj, do których przepisów idzie (ID).

## Krok 5. Zapisz plik

Zapisz `$DIET/Plan i lista zakupów/RRRR-MM-DD – plan N dni.md` (data pierwszego dnia), np. przez heredoc w shellu:

```markdown
---
type: plan
od: RRRR-MM-DD
do: RRRR-MM-DD
przepisy: [S?, O?, ...]
---
# Plan na N dni (DD–DD.MM.RRRR)

Logika: <co spina plan, ile przepisów i pozycji na liście; życzenie użytkownika>.

| Dzień | 10:00 Śniadanie | 13:00 Obiad / 18:00 Kolacja (×2) | kcal* dzień | Białko |
|---|---|---|---|---|
| **Pt 30.10** · lekki (TSS 45) | S10 Nazwa (~775) | O3 Nazwa (~850 ×2; modyfikacje) | ~2475 | ~150 g |

*kcal bez oleju. Zamiany: <jeśli są>.

## Lista zakupów

### 1. Warzywa i owoce
- [ ] Produkt – **ilość** · ID przepisów
...

## Przygotowanie – skrót
- **Dzień godzina:** co zrobić (obiad gotowany od razu ×2, połowa na 18:00).
- Resztki: co zostaje i gdzie je wykorzystać.
```

Kluczowe pole to `do:`, bo od niego zależy archiwizacja przy następnym uruchomieniu.

## Krok 6. Odpowiedź w czacie (krótko, po polsku)

1. Jedno zdanie o tym, co spina plan.
2. Tabela dni: typ dnia (trening), śniadanie, obiad/kolacja, kcal i białko; przy ciężkich dniach co dodano (węgle, posiłek regeneracyjny, jedzenie na trening).
3. Lista zakupów zwięźle, w punktach według działów, z osobnym punktem „Sprawdź w domu”.
4. Jedna praktyczna wskazówka (np. co kupić najpierw albo co ugotować rano).
5. Co przeniesiono do `Plan i lista zakupów/Archiwum/` i nazwa nowego pliku w folderze „Plan i lista zakupów”.
