# Skill repo: conventions

This file is the **only** place the rules live. `README.md` is just setup. Vocabulary is in `GLOSSARY.md`; past decisions are in `docs/adr/`. Use the glossary terms (Own skill, Third-party skill, Install target, …) exactly.

## How work starts

- Every new skill or bigger change starts with a `/grill-with-docs` session.
- Settled terms go into `GLOSSARY.md` straight away; decisions that are hard to reverse, surprising and a real trade-off get an ADR in `docs/adr/`.

## Layout

```
skills/<category>/<name>/SKILL.md     one Own skill per folder (extra files next to SKILL.md are fine)
targets.txt                           one Install target per Own skill
skills.sh                             install | list
scripts/check.sh                      validation (pre-commit hook + GitHub Action)
CHANGELOG.md                          dated entries, newest first
```

- Categories are folders under `skills/` (`pkm`, …). Add one only when a skill does not fit an existing one.
- Only Own skills live here. Third-party skills are never copied in; install them from their own Source.

## Naming

- Folder name = frontmatter `name`, kebab-case.
- A name **never changes** after the first install (it is the `/command` and the Lock file key). A rename = remove the old skill + add a new one, with its own CHANGELOG line.

## Writing a skill

- Frontmatter needs `name` and `description`. The description says what the skill does **and** when to use it.
- **The skill's name sets its language**: a Polish name (`raport-tygodnia`, `przeglad`) → description and body in Polish; an English name (`explain-to-inbox`) → English. Pick the name with this in mind, because names never change.
- Trigger phrases in the description are in the language the user actually speaks to Claude (often Polish), whatever the skill's language.

## Installing

- Never edit skills in `~/.agents/skills`, `~/.claude/skills` or a project's `.claude/skills`. Edit here, then run `./skills.sh install` (ADR-0001).
- Every Own skill has exactly one line in `targets.txt`: `global` or an absolute project folder.
- Agents are always `universal claude-code`: the Canonical copy goes in `.agents/skills`, Claude Code gets an Agent link.
- Third-party skills: `npx skills add <owner>/<repo> --skill <name> -g -a universal claude-code`.

## Every change

1. Edit the skill (and `targets.txt` if it is new).
2. Add a line to `CHANGELOG.md` under today's date: `- <category>/<name>: <what changed>`.
3. `./skills.sh install`, try the skill, then commit. The pre-commit hook runs `scripts/check.sh`.
