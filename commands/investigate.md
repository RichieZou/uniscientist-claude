---
name: investigate
description: Launch an agentic research investigation using UniScientist methodology. Iteratively gathers evidence, derives results, and updates hypotheses to answer a research question.
args:
  - name: question
    description: The research question or problem to investigate
    required: true
  - name: depth
    description: Investigation depth (quick/standard/deep)
    required: false
    default: standard
  - name: zotero
    description: Enable Zotero integration for paper management (yes/no)
    required: false
    default: "yes"
tags: [Research, Investigation, Evidence, UniScientist]
---

# /investigate - Agentic Research Investigation

Launch a deep, evidence-driven investigation of the research question "$question" using the UniScientist methodology with depth "$depth".

## Workflow

### Phase 0: Setup

1. Create an output directory: `outputs/investigate-{YYYY-MM-DD-HHmm}/`
2. Initialize a research log: `research-log.md`
3. If zotero is enabled, create a Zotero collection: `Investigation-{short-topic}-{YYYY-MM}`

### Phase 1: Landscape Mapping

1. Generate 3-5 complementary search queries from the question
2. Execute WebSearch for each query
3. If zotero enabled, search Zotero library with `zotero_semantic_search`
4. Identify key themes, authors, and terminology
5. Record initial hypothesis and confidence level (typically LOW)

### Phase 2: Deep Evidence Gathering

1. Visit top 5-10 promising URLs with WebFetch
2. For academic papers: import to Zotero via DOI, read full text
3. For quantitative claims: verify with Bash (Python computation)
4. Update hypothesis after each evidence acquisition
5. Track confidence level changes

### Phase 3: Gap Analysis and Refinement

1. Identify remaining evidence gaps
2. Design targeted queries to fill gaps
3. Search for contradictory evidence specifically
4. Resolve any conflicts discovered
5. Update hypothesis to reflect all evidence

### Phase 4: Final Verification (deep mode only)

1. Cross-check key conclusions with independent sources
2. Recompute any quantitative results
3. Search for very recent developments (last 3 months)
4. Address edge cases and limitations

### Phase 5: Report Generation

1. Write structured report to `outputs/investigate-{timestamp}/report.md`:
   - Executive Summary (with confidence level)
   - Methodology
   - Evidence Chain
   - Analysis
   - Conclusions
   - Limitations
   - References
2. Write evidence chain to `outputs/investigate-{timestamp}/evidence.md`
3. If zotero enabled, export references as BibTeX

## Depth Budget

| Depth | Tool Calls | Search Rounds | Expected Time |
|-------|-----------|---------------|---------------|
| quick | ~10 | 1 | 2-5 min |
| standard | ~30 | 2-3 | 5-15 min |
| deep | ~60 | 4-5 | 15-30 min |

## Usage Examples

```bash
# Basic usage
/investigate "What are the state-of-the-art methods for multi-objective neural architecture search?"

# Quick investigation
/investigate "What is the current best performance on ImageNet?" quick

# Deep investigation without Zotero
/investigate "Can reinforcement learning solve optimal power flow problems?" deep no
```
