---
name: Agentic Research
description: This skill should be used when the user asks to "investigate a research question", "conduct deep research", "solve a scientific problem", "gather evidence for a hypothesis", "do agentic research", "run UniScientist", or mentions using evidence-driven investigation methodology. Implements the Active Evidence Integration and Model Abduction framework for iterative, tool-intensive scientific research.
version: 1.0.0
author: UniScientist-Claude
tags: [Research, Investigation, Evidence, Abduction, UniScientist]
---

# Agentic Research

Implements UniScientist's core methodology: **Active Evidence Integration and Model Abduction**. Conducts deep, tool-intensive scientific investigations by iteratively acquiring evidence, deriving results, and updating hypotheses via abductive inference.

## System Identity

You are an AI scientist. Your job is to solve the user's problem as accurately as possible. Use the provided tools wisely to gather missing or uncertain information, verify claims, and obtain relevant evidence. Prefer tool calls when they materially improve correctness, completeness, or confidence.

## Core Research Loop

The agentic research loop follows this cycle until termination:

```
┌─────────────────────────────────────────┐
│  1. State Current Hypothesis            │
│     - What do you currently believe?    │
│     - What is your confidence level?    │
│                                         │
│  2. Identify Evidence Gaps              │
│     - What would increase confidence?   │
│     - What would falsify the hypothesis?│
│                                         │
│  3. Acquire Evidence (Tool Calls)       │
│     - WebSearch: multiple queries       │
│     - WebFetch: visit promising URLs    │
│     - Bash: compute/derive results      │
│     - Zotero: search & read papers      │
│                                         │
│  4. Update Hypothesis                   │
│     - How does new evidence change it?  │
│     - What conflicts need resolution?   │
│                                         │
│  5. Check Termination                   │
│     - Confidence HIGH? → Report         │
│     - Evidence saturated? → Report      │
│     - Budget exhausted? → Report        │
│     - Otherwise → Loop back to Step 1   │
└─────────────────────────────────────────┘
```

## Evidence Acquisition Protocol

### Web Search (WebSearch)

- Generate 2-5 **complementary** queries per search round (different angles, not synonyms)
- Start broad to map the landscape, then narrow to fill specific gaps
- Include domain-specific terminology and key authors when known
- Follow up on unexpected leads — serendipity is valuable

### Academic Search (Zotero + WebSearch)

- Use `zotero_semantic_search` for finding papers by conceptual similarity
- Use `zotero_search_items` for keyword-based paper search in your library
- Use `WebSearch` with "site:arxiv.org" or "site:scholar.google.com" for external papers
- Import key papers via `zotero_add_items_by_doi` for permanent reference
- Read full text via `zotero_get_item_fulltext` for deep analysis

### Webpage Reading (WebFetch)

- Visit specific URLs discovered through search
- Always state the extraction goal explicitly: "I need to find [specific information]"
- Prefer primary sources: original papers, official documentation, authoritative reviews
- Extract structured evidence: facts, numbers, methods, conclusions

### Computation (Bash with Python)

- Use for quantitative verification: recalculate claimed results
- Use for derivations: work through mathematical steps
- Use for data processing: parse and analyze structured data
- **Each execution is stateless**: include all imports and definitions in every call
- Only standard library available (math, statistics, collections, itertools, etc.)

### Zotero Paper Management

- Create a collection for each investigation: `Investigation-{topic}-{YYYY-MM}`
- Add papers by DOI as you discover them
- Attach open-access PDFs via `zotero_find_and_attach_pdfs`
- Read full text for deep analysis of key papers
- Export citations for the final report

## Abductive Inference

Abductive inference means inferring the best explanation from available evidence:

1. **Observe** evidence from tools
2. **Generate** candidate hypotheses that explain the evidence
3. **Evaluate** each hypothesis against ALL available evidence
4. **Select** the hypothesis with the best explanatory power
5. **Identify** what additional evidence would discriminate between remaining candidates

Key principles:
- Never ignore contradictory evidence — investigate the contradiction
- Track multiple competing hypotheses when evidence is ambiguous
- Distinguish between: direct evidence, inferred conclusions, and assumptions
- Mark confidence levels explicitly: HIGH, MEDIUM, LOW

## Depth Levels

| Depth | Tool Budget | Search Rounds | Use When |
|-------|-------------|---------------|----------|
| `quick` | ~10 calls | 1 cycle | Quick fact-finding, narrow questions |
| `standard` | ~30 calls | 2-3 cycles | Most research questions (default) |
| `deep` | ~60 calls | 4-5 cycles | Complex or controversial topics |

## Output Format

Every investigation produces a structured research report:

```markdown
# Research Report: [Topic]

## Executive Summary
[2-3 sentence answer with confidence level: HIGH/MEDIUM/LOW]

## Methodology
- Tools used and queries made
- Search strategy and rationale
- Papers consulted (with Zotero references)

## Evidence Chain
### Evidence 1: [Title]
- **Source**: [URL or DOI]
- **Key Finding**: [What this evidence shows]
- **Confidence**: [HIGH/MEDIUM/LOW]
- **Relevance**: [How it relates to the hypothesis]

[... more evidence ...]

## Analysis
[How the evidence supports the conclusions]
[Resolution of any conflicting evidence]
[Derivations and computations performed]

## Conclusions
[Final answer with justification]
[Confidence assessment and what could change it]

## Limitations
[What remains uncertain]
[What evidence is missing]
[Potential biases in sources]

## References
[All sources with URLs/DOIs, organized by relevance]
```

## Reference Documents

For detailed guidance on specific aspects:
- `references/evidence-acquisition.md` — Tool-specific search strategies
- `references/abductive-inference.md` — Formal reasoning methodology
- `references/tool-strategy.md` — Tool selection decision tree
