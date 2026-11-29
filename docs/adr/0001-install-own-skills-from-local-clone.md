# Install Own skills from the local clone, not from GitHub

On this Workstation, every Own skill is installed with `npx skills add` pointing at the local clone of the Skill repo (re-run via `install.sh` after each edit), even though the repo also lives on a private GitHub remote. We chose this over installing from GitHub because each Lock file entry has exactly one Source: developing locally and releasing from GitHub would mean switching the Source back and forth on every change, and `npx skills update` silently skips local Sources while overwriting local edits for GitHub ones. Git history in the clone is the version record; GitHub is the backup and the Source for other Workstations.

## Consequences

- Uncommitted edits get installed too: `install.sh` installs the working copy, not the last commit.
- `npx skills check` / `update` do nothing for Own skills; `install.sh` is the update command.
