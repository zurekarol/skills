# Skills

A private home for the skills I write myself, plus the shared vocabulary for how skills reach my workstations.

## Language

### Skills and where they come from

**Skill**:
A self-contained folder of instructions that teaches an **Agent** how to do one task.
_Avoid_: prompt, command, plugin

**Own skill**:
A **Skill** written by me and kept in the **Skill repo**.
_Avoid_: private skill, my skill (ambiguous: "my skills" means every **Installed skill**)

**Third-party skill**:
A **Skill** written by someone else and installed from their **Source**, never copied into the **Skill repo**.
_Avoid_: public skill, external skill, vendored skill

**Skill repo**:
The single private repository that holds every **Own skill**. Only I can install from it.
_Avoid_: skills library, collection

**Category**:
A folder in the **Skill repo** that groups **Own skills** by area, e.g. `pkm`.
_Avoid_: group, namespace, plugin

**Source**:
The place a **Skill** is installed from: a git repository or a local path.
_Avoid_: origin, registry

### Skills on a workstation

**Workstation**:
A machine where I install **Skills**.
_Avoid_: host, computer

**Agent**:
A coding agent that reads **Installed skills**, e.g. Claude Code.
_Avoid_: tool, client

**Installed skill**:
A **Skill** present on a **Workstation** and recorded in its **Lock file**, whether it is an **Own skill** or a **Third-party skill**.
_Avoid_: synced skill, local skill

**Lock file**:
The per-**Workstation** record of every **Installed skill**, with its **Source** and content fingerprint.
_Avoid_: manifest, registry

**Canonical copy**:
The single real copy of an **Installed skill** on a **Workstation**. Every **Agent link** points to it.
_Avoid_: master copy, original

**Agent link**:
A pointer that makes a **Canonical copy** visible to one **Agent**.
_Avoid_: shortcut, alias

**Global install**:
An **Installed skill** available to an **Agent** in every folder of the **Workstation**, recorded in the **Workstation**'s global **Lock file**.
_Avoid_: user install, system install

**Project install**:
An **Installed skill** available to an **Agent** only inside one project folder, recorded in that folder's own **Lock file**.
_Avoid_: local install (confused with installing from a local path)

**Install target**:
Where one **Own skill** goes on a **Workstation**: either **Global install** or one named project folder. Every **Own skill** has exactly one.
_Avoid_: destination, scope
