# skills

My private Own skills, installed with [`npx skills`](https://github.com/vercel-labs/skills).

## Setup on a Workstation

```bash
git clone git@github.com:zurekarol/skills.git
cd skills
./skills.sh install   # installs every skill to its target in targets.txt, enables the git hook
./skills.sh list      # global skills + every project folder from targets.txt
```

Needs Node.js 22.20+ (for `npx skills`).

Rules for adding or changing skills: [CLAUDE.md](./CLAUDE.md). Vocabulary: [GLOSSARY.md](./GLOSSARY.md). Decisions: [docs/adr/](./docs/adr/).
