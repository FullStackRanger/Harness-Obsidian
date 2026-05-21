# Personal Harness — LLM Wiki + Developer's Second Brain

An Obsidian vault that an agent (Claude Code) maintains for you. Plain Markdown,
`[[wikilinks]]`, YAML frontmatter — no plugins, no database, no lock-in. Combines
Karpathy's **LLM Wiki** pattern (atomic, cross-linked concept pages ingested from
what you read) with a **developer's second brain** (ADRs, debriefs, projects).

## What you get

| Command | Does |
|---------|------|
| `/wiki-ingest <url\|path>` | Reads a source, extracts atomic concepts, creates/enriches concept pages, writes a source note, cross-links, updates the index. |
| `/wiki-query "<question>"` | Closed-book answer over **your vault only**, with wikilink citations + flagged gaps. |
| `/adr "<decision>"` | Numbered Architecture Decision Record. |
| `/debrief "<topic>"` | Post-mortem / retro with action items, linked to projects & ADRs. |
| `/project "<name>"` | Project tracker (goal, status, next actions, log). |

## Layout

```
00-Index/    Map of Content (master index)
10-Wiki/     Atomic concept pages          ← the LLM Wiki
20-Sources/  One note per ingested source
30-Projects/ Active project trackers       ┐
40-ADR/      Architecture Decision Records  ├ the second brain
50-Debriefs/ Post-mortems & retros         ┘
60-Daily/    Optional daily capture
_templates/  Note templates
CLAUDE.md    The agent's operating contract
```

## Setup (≈5 min)

1. **Prereqs:** [Obsidian](https://obsidian.md) + [Claude Code](https://docs.claude.com/en/docs/claude-code)
   (`npm i -g @anthropic-ai/claude-code`, needs Node 18+).
2. **Place the vault** wherever you keep them, e.g. `~/vaults/harness`.
3. **Open it in Obsidian:** *Open folder as vault* → pick the vault root.
4. **Wire up commands (optional global access):**
   ```bash
   chmod +x install.sh && ./install.sh
   ```
   Or skip it — running `claude` from inside the vault auto-loads `./.claude/commands`.

## Verify (do this first)

From the vault root:

```bash
claude
```
Then in the session:
```
/wiki-query "what do I know about RAG?"
```
It should find the seeded `retrieval-augmented-generation.md`, answer with a
`[[rag]]` citation, and report high confidence. Then try a live ingest:
```
/wiki-ingest https://en.wikipedia.org/wiki/Vector_database
```
Expect new pages in `10-Wiki/`, a `src-` note in `20-Sources/`, and a `MOC.md` diff.

## Conventions

- One concept per Wiki page (atomicity is the whole point).
- Filenames `kebab-case.md`; dates live in frontmatter (ADR/debrief/daily are date-prefixed).
- The agent enriches existing pages instead of duplicating — see `CLAUDE.md` for the full contract.
