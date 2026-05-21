---
description: Answer a question by synthesizing ONLY what's in the vault, with wikilink citations and explicit gap-flagging.
argument-hint: "<question>"
allowed-tools: Read, Glob, Grep
---

# /wiki-query

Question: **$ARGUMENTS**

## Rules
- Answer **only** from the contents of this vault. This is a closed-book query
  over your own notes, not a general-knowledge answer.
- If the vault doesn't cover it, say so plainly and list what's missing.

## Sequence
1. **Search.** `Grep`/`Glob` across `10-Wiki/`, `20-Sources/`, `40-ADR/`,
   `50-Debriefs/` for terms in the question (and obvious synonyms/aliases).
2. **Read** the matching notes fully before answering.
3. **Synthesize** a direct answer. Inline-cite every claim with the concept page
   it came from, e.g. "RAG grounds generation in retrieved context [[rag]]."
4. **Show provenance.** End with:
   - `Sources consulted:` — bulleted `[[wikilinks]]` you actually used.
   - `Confidence:` — low/medium/high based on coverage + page `status`/`confidence`.
   - `Gaps:` — concepts the question implies that have no page (candidates for
     a future `/wiki-ingest`).

Keep the answer tight and structured. Do not pad with general knowledge.
