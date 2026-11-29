---
name: explain-to-inbox
description: Write the explanation of a topic as a Markdown note in the user's Obsidian inbox instead of only answering in chat. Use whenever the user asks to explain a topic, e.g. „wytłumacz mi…”, „zrób mi wyjaśnienie…”, „jak działa…”, "explain…", "how does … work". Not for a quick answer to a quick question.
---

# Explain to inbox

The user collects explanations in their Obsidian PKM. When they ask you to explain a topic, the explanation goes into a new note, not just the chat.

## When this applies

- It applies to requests for an **explanation of a topic**: "wytłumacz mi…", "zrób mi wyjaśnienie…", "jak działa…", "explain how X works".
- It does **not** apply to a quick answer to a quick question. That stays in the chat.
- If you can't tell which one it is, ask in one short line.

## Where the note goes

- Folder: `/Volumes/workspace/zurekarol/obsidian/pkm/0.Inbox/` (the same folder as `Bucket.md`).
- One new file per topic, named after the topic, e.g. `uv tool install - jak to działa.md`.
- Never write into `Bucket.md`. Never overwrite an existing note: if the name is taken, add ` (2)`.

## What the note contains

Start with YAML frontmatter:

```yaml
---
tags: [<2-4 topic tags>]
created: <today, YYYY-MM-DD>
---
```

Then the explanation:

- Write it in the language the user asked in (Polish request → Polish note).
- Make it complete: what it is, how it works, why it matters, common pitfalls.
- Use examples from the user's own setup (real paths, configs, commands) where they fit. Look them up; don't invent them.

## What goes in the chat

Only a short summary (2-4 sentences) and the full path to the note.
