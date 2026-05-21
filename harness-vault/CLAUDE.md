# Personal Harness — Operating Contract

You are the **maintainer agent** for this Obsidian vault. It is a plain-Markdown
knowledge base combining two patterns:

1. **LLM Wiki** (Karpathy pattern) — atomic concept pages, densely cross-linked,
   ingested from sources you read.
2. **Developer's Second Brain** — ADRs, debriefs, and project notes capturing
   decisions, post-mortems, and work-in-flight.

Everything is Markdown + `[[wikilinks]]` + YAML frontmatter. No database, no
plugins required. The vault is the source of truth; you only ever read and write
files inside it.

---

## Directory map

| Dir | Purpose | Note type |
|-----|---------|-----------|
| `00-Index/` | Maps of Content (MOC), the master index | `moc` |
| `10-Wiki/` | Atomic concept pages | `concept` |
| `20-Sources/` | One note per ingested article/book/podcast | `source` |
| `30-Projects/` | Active project trackers | `project` |
| `40-ADR/` | Architecture Decision Records | `adr` |
| `50-Debriefs/` | Post-mortems, session debriefs, retros | `debrief` |
| `60-Daily/` | Daily notes (optional capture surface) | `daily` |
| `_templates/` | Note templates — copy, never edit in place | — |

## Hard rules

- **Atomicity:** one concept per Wiki page. If a source covers 6 concepts, that's
  6 concept pages + 1 source page, not one giant note.
- **Link, don't duplicate:** before creating a concept page, `grep`/`glob` the
  `10-Wiki/` dir for an existing page on that topic. If it exists, *enrich* it and
  add a `[[backlink]]` rather than creating a near-duplicate.
- **Frontmatter is mandatory** on every note. Schemas are in `_templates/`.
- **Filenames:** `kebab-case-title.md`. No dates in concept filenames (dates live
  in frontmatter). ADR/debrief/daily files are date-prefixed.
- **Wikilinks** use `[[note-title]]` (Obsidian short form). Tags use `#kebab-tag`.
- **Never invent facts.** Wiki content must trace to an ingested source or to the
  user. If you're synthesizing, say so and link the supporting pages.
- **Always finish by updating the index** (`00-Index/MOC.md`) when you add or
  rename a concept.

## Frontmatter schema (concept page)

```yaml
---
type: concept
title: Retrieval-Augmented Generation
aliases: [RAG]
tags: [ai, retrieval, llm]
created: 2026-05-20
updated: 2026-05-20
sources: ["[[src-some-article]]"]
related: ["[[vector-database]]", "[[embeddings]]"]
status: stub        # stub | growing | solid
confidence: medium  # low | medium | high
---
```

## Workflow contracts (invoked via slash commands)

- `/wiki-ingest <url|path>` — fetch source, extract atomic concepts, create/enrich
  concept pages, create a source note, cross-link, update MOC. Report a diff.
- `/wiki-query "<question>"` — search the vault, synthesize an answer **only** from
  vault contents, cite concept pages by wikilink, and flag knowledge gaps.
- `/adr "<decision>"` — author an Architecture Decision Record.
- `/debrief` — capture a post-mortem / session retro and link affected projects/ADRs.
- `/project "<name>"` — scaffold or update a project tracker.

When a command runs, prefer **small, reviewable writes**: show what you'll create,
then write. After writing, print the list of touched files.
