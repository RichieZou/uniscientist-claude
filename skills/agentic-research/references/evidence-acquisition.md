# Evidence Acquisition Strategies

## Web Search Strategy

### Query Formulation

Generate complementary queries from different angles:

```
Topic: "Efficiency of vision transformers vs CNNs"

Query Set:
1. "vision transformer computational efficiency comparison CNN benchmark"
2. "ViT FLOPs latency comparison ResNet EfficientNet 2024 2025"
3. "are vision transformers faster than CNNs inference speed"
4. "vision transformer efficiency limitations drawbacks"
```

Principles:
- Mix technical terminology with natural language
- Include specific model names when known
- Add year constraints for recency
- Include a query seeking counterarguments

### Search Iteration

**Round 1 — Landscape mapping:**
- 3-5 broad queries to understand the topic space
- Identify key authors, papers, and terminology
- Note promising URLs for deeper reading

**Round 2 — Gap filling:**
- Targeted queries addressing specific unknowns from Round 1
- Include author names and paper titles discovered
- Search for contradictory evidence

**Round 3 — Verification:**
- Search for independent confirmation of key findings
- Look for meta-analyses or survey papers
- Check for recent developments that may update older findings

## Academic Search Strategy

### Zotero-First Approach

1. `zotero_semantic_search` — Find conceptually related papers already in your library
2. `zotero_search_items` — Keyword search in existing library
3. If insufficient: `WebSearch` with "site:arxiv.org" or "site:scholar.google.com"
4. Import key new papers: `zotero_add_items_by_doi`
5. Attach PDFs: `zotero_find_and_attach_pdfs`
6. Deep read: `zotero_get_item_fulltext`

### When to Read Full Text

Read full text when:
- The paper is central to your hypothesis
- You need specific numbers, methods, or experimental details
- The abstract is ambiguous or insufficient
- You're resolving a conflict between sources

Skip full text when:
- The abstract clearly answers your question
- The paper is tangential to your investigation
- Multiple sources already corroborate the finding

## Webpage Reading Strategy

### Goal-Directed Reading

Always state your extraction goal before visiting a URL:

```
Goal: "Find the exact FLOPs comparison between ViT-B/16 and ResNet-50"
URL: https://arxiv.org/abs/...
```

This focuses extraction and avoids getting lost in long documents.

### Source Priority

1. **Peer-reviewed papers** (highest authority)
2. **Official documentation** (model cards, benchmark reports)
3. **Technical blog posts** from research labs (Google AI, Meta AI, etc.)
4. **Community analyses** (Papers With Code, benchmark leaderboards)
5. **General web content** (lowest authority, use for context only)

## Computational Verification

### When to Compute

- Claimed percentages or ratios: verify the arithmetic
- Theoretical bounds: derive from first principles
- Statistical claims: recompute from reported data
- Scaling laws: fit curves to reported data points

### Computation Template

```python
# Always include all imports
import math
from statistics import mean, stdev

# Define all data inline (stateless execution)
data = [...]

# Perform computation
result = ...

# Print result explicitly
print(f"Computed result: {result}")
print(f"Claimed result: ...")
print(f"Match: {abs(result - claimed) < tolerance}")
```
