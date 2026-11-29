---
name: przeglad
description: Guide the user's weekly PKM review in their Obsidian vault — tidy the Bucket, books, new resources and projects, propose changes one by one, and save a weekly review note. Use when the user says „zrób przegląd”, „przegląd tygodnia”, „przegląd weekly”, „porządki w PKM”, „/przeglad weekly”. Not for the training week report (that is raport-tygodnia).
---

# Przegląd (PKM review)

The vault defines **what** to check; this skill defines **how** to run the review. Never hard-code a checklist here: read it from the vault every time.

Vault root: `/Volumes/workspace/zurekarol/obsidian/pkm` (run all paths relative to it). Talk to the user and write notes in Polish.

## Modes

Only `weekly` exists for now. If the user asks for `daily` or `monthly`, say it isn't built yet and stop.

## Step 1. Read the index

Open `0.Review/_Przeglądy.md`. Every row is one area, done **in table order**. For each row with `Przegląd = weekly`, read the linked checklist and rules.

Resolve `[[Name]]` like Obsidian does: find `Name.md` anywhere in the vault (a `#Heading` part points to that section). If a link doesn't resolve, report it and skip the row; don't guess the rules.

Rows with `Kto = ręcznie` are not checked: collect their checklist items for the "Do zrobienia ręcznie" section (Step 4).

## Step 2. Report

Check each `agent` row against its checklist and rules, then show **one report** for all areas before changing anything. Per area: what you found, and what breaks a rule. Useful facts per area:

- **Bucket**: every item in `0.Inbox/Bucket.md`, with where it should go according to the decision tree in `RULES` (project → area → resource → archive → drop).
- **Książki**: every note in `2.Areas/4-L-Książki/` with `type: book` (skip `_`-prefixed files). Count per `status` against the limits; flag statuses the rules don't define, empty statuses, and `done` books with an empty *Najważniejsze wnioski* section.
- **Resources**: files in `3.Resources/` modified in the last 7 days (`find 3.Resources -name '*.md' -mtime -7`). Per file: right place in PARA? needs distill?
- **Projekty**: every `1.Projects/*/_Projekt.md`. Flag a project folder without `_Projekt.md`, missing `state` / goal / `end` / tasks, more `active` projects than the limit, and **stuck** projects: `state: active` with no file in its folder modified for 14 days (`find <folder> -mtime -14` returns nothing), or past `end`.

## Step 3. Propose changes, one at a time

Go through the problems from the report one by one. For each, propose **one concrete change** and apply it only after the user says yes. The user may also say no, skip, or ask for something else.

Hard rules:
- **Never delete** a file or text. "Drop" means move it to the matching folder under `4.Archive/`.
- Never overwrite an existing file; move with a new name if needed.
- When moving a Bucket item into a note, remove it from `Bucket.md` only after it has been written to its new place.

For a **stuck project**: read all notes in its folder, then propose **1–3 next steps**, each small enough for 30 minutes and concrete enough to start without thinking. The user picks one (it goes to the top of *Zadania* in `_Projekt.md` as `- [ ]`) or changes `state` to `paused` / `waiting` (ask what for → `waiting_for`).

## Step 4. Save the weekly note

Write `0.Review/Tygodniowe/<ISO week>.md` (`date +%G-W%V`, e.g. `2026-W48.md`; create the folder if needed). If it already exists, append a new section with the time instead of overwriting.

```markdown
---
type: review
week: 2026-W48
created: 2026-11-29
---

# Przegląd 2026-W48

## Wynik
<per area, 1-3 lines: state and what's left>

## Zmiany
- <every change applied in Step 3>

## Do zrobienia ręcznie
- [ ] <every checklist item from rows with Kto = ręcznie>
```

If a note from the previous week exists, compare against it in *Wynik* (e.g. "Bucket: 6 → 0").

In the chat, end with a 2-3 sentence summary and the path to the note.
