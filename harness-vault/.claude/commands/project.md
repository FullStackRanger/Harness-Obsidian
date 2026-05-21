---
description: Scaffold or update a project tracker note.
argument-hint: "<project name>"
allowed-tools: Read, Write, Edit, Glob, Grep
---

# /project

Project: **$ARGUMENTS**

1. `Glob` `30-Projects/` for an existing note matching the name.
   - **Exists:** open it, update `Status` / `Next actions` / `Log`, bump `updated:`.
   - **New:** create `30-Projects/<kebab-name>.md` from `_templates/project.md`.
2. Maintain these sections: **Goal**, **Status** (`active`/`paused`/`done`),
   **Stack**, **Next actions** (checkboxes), **Decisions** (links to `40-ADR/`),
   **Log** (reverse-chronological dated entries).
3. Link related concept pages and sources via `[[wikilinks]]`.
4. Report what changed.
