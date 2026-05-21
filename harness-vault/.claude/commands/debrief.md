---
description: Capture a post-mortem / session retro and link affected projects and ADRs.
argument-hint: "<topic or incident>"
allowed-tools: Read, Write, Glob, Grep
---

# /debrief

Subject: **$ARGUMENTS**  (if empty, debrief the current session's work)

1. Create `50-Debriefs/<YYYY-MM-DD>-<kebab-topic>.md` from `_templates/debrief.md`.
2. Fill the structure:
   - **What happened** — factual timeline, no blame.
   - **What went well** — keep doing.
   - **What hurt** — root causes, not symptoms.
   - **Action items** — each as a checkbox `- [ ]`, owner + due where known.
   - **Links** — `[[wikilinks]]` to affected `30-Projects/` and `40-ADR/` notes.
3. If an action item implies a durable lesson, suggest a `/wiki-ingest` or a new
   concept page to capture it.
4. Report the created path and the action-item count.
