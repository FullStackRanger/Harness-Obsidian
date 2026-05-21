---
description: Ingest a URL or file into the LLM Wiki — extract atomic concepts, create/enrich pages, cross-link, update the index.
argument-hint: <url-or-path>
allowed-tools: WebFetch, Read, Write, Edit, Glob, Grep, Bash
---

# /wiki-ingest

Ingest the source at: **$ARGUMENTS**

Follow this sequence exactly. Show your plan before writing files.

## 1. Acquire the source
- If `$ARGUMENTS` is a URL, use `WebFetch` to retrieve and read the full content.
- If it's a local path, `Read` it.
- If acquisition fails, stop and report — do not fabricate content.

## 2. Extract atomic concepts
- Identify 3–8 **atomic** concepts (one idea each). Be ruthless about splitting.
- For each concept, draft: a one-line definition, 2–4 sentences of substance, and
  why it matters. Keep it source-faithful; mark any synthesis explicitly.

## 3. Deduplicate against the existing vault
- For each concept, `Grep` `10-Wiki/` for the title and aliases.
- **If a page exists:** enrich it (append a section, add the new source to
  `sources:`, bump `updated:` and `status:`). Do NOT create a duplicate.
- **If not:** create `10-Wiki/<kebab-title>.md` from `_templates/concept.md`.

## 4. Create the source note
- Create `20-Sources/src-<kebab-title>.md` from `_templates/source.md`.
- Fill `url`, `author`, `ingested` date, a 3-bullet summary, and a
  `concepts:` list of `[[wikilinks]]` to every page touched in step 3.

## 5. Cross-link
- In each concept page, ensure `sources:` includes `[[src-...]]` and `related:`
  links to at least one other relevant existing concept (search to find them).
- Add reciprocal `[[backlinks]]` where natural.

## 6. Update the index
- Edit `00-Index/MOC.md`: add new concepts under the right topic heading
  (create the heading if needed), alphabetical within section.

## 7. Report
Print a diff-style summary:
```
CREATED  10-Wiki/<x>.md
ENRICHED 10-Wiki/<y>.md  (+section, +source)
CREATED  20-Sources/src-<...>.md
UPDATED  00-Index/MOC.md (+2 concepts)
```
