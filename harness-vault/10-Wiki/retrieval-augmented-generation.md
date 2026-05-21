---
type: concept
title: Retrieval-Augmented Generation
aliases: [RAG]
tags: [ai, retrieval, llm]
created: 2026-05-20
updated: 2026-05-20
sources: []
related: []
status: solid
confidence: high
---

# Retrieval-Augmented Generation

> Grounding an LLM's output in documents fetched at query time instead of relying
> solely on parametric memory.

## What it is
RAG retrieves relevant chunks from an external store (often a vector database),
injects them into the prompt as context, and lets the model generate an answer
conditioned on that retrieved evidence. It decouples knowledge from weights.

## Why it matters
Cuts hallucination, lets you update knowledge without retraining, and provides
citations. It's the backbone of most production "chat with your data" systems.

## See also
_(no related pages yet — ingest more to grow the graph)_
