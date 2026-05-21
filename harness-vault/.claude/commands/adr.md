---
description: Author an Architecture Decision Record from a short decision statement.
argument-hint: "<the decision>"
allowed-tools: Read, Write, Glob, Grep
---

# /adr

Decision to record: **$ARGUMENTS**

1. Determine the next ADR number: `Glob` `40-ADR/` for the highest `NNNN-` prefix
   and increment (zero-padded to 4 digits, e.g. `0007`).
2. Create `40-ADR/<NNNN>-<kebab-title>.md` from `_templates/adr.md`.
3. Fill: **Context** (forces at play), **Decision** (what we chose, active voice),
   **Alternatives considered** (≥2, with why-not), **Consequences**
   (positive, negative, and follow-ups), **Status** (`proposed`).
4. Cross-link any concept pages or projects referenced via `[[wikilinks]]`.
5. Report the created file path and a one-line summary of the decision.

Be decisive and concrete. An ADR with vague consequences is useless later.
