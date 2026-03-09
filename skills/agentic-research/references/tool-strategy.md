# Tool Strategy Decision Tree

## Tool Selection

```
Question: What information do I need?
│
├── Broad landscape / current state of a topic?
│   └── WebSearch (2-5 complementary queries)
│
├── Specific academic paper or result?
│   ├── Already in Zotero library?
│   │   └── zotero_semantic_search / zotero_search_items
│   └── Not in library?
│       ├── WebSearch with "site:arxiv.org" or "site:scholar.google.com"
│       └── Import via zotero_add_items_by_doi
│
├── Detailed content from a specific URL?
│   └── WebFetch (state extraction goal)
│
├── Deep analysis of a specific paper?
│   ├── zotero_get_item_fulltext (if in library)
│   └── WebFetch on paper URL (if not in library)
│
├── Quantitative verification or computation?
│   └── Bash (Python, standard library only)
│
└── Organize references for citation?
    └── zotero_create_collection + zotero_add_items_by_doi
```

## Tool Combination Patterns

### Pattern 1: Search → Visit → Verify

1. WebSearch to find relevant pages
2. WebFetch on top 3-5 results to extract evidence
3. Bash (Python) to verify any quantitative claims

### Pattern 2: Scholar → Import → Read

1. WebSearch for academic papers
2. zotero_add_items_by_doi to import key papers
3. zotero_find_and_attach_pdfs for open-access PDFs
4. zotero_get_item_fulltext for deep reading

### Pattern 3: Compute → Search → Validate

1. Bash (Python) to derive theoretical predictions
2. WebSearch to find empirical data
3. Bash (Python) to compare theoretical vs. empirical

### Pattern 4: Multi-Angle Search

1. WebSearch for general web perspective
2. WebSearch with "site:arxiv.org" for academic perspective
3. zotero_semantic_search for related work in your library
4. Synthesize across all three sources

## Error Recovery

| Error | Recovery |
|-------|----------|
| WebSearch returns no results | Rephrase query; try broader terms; remove year constraints |
| WebFetch fails on a URL | Try alternative URLs found in search; skip and note limitation |
| Bash timeout | Simplify computation; break into smaller steps |
| Zotero DOI import fails | Try adding by URL instead; note paper metadata manually |
| Contradictory search results | Investigate the contradiction — it's often informative |

## Budget Management

Track tool usage against your depth budget:

- **Quick (10 calls)**: 3 searches + 3 visits + 2 computes + 2 Zotero ops
- **Standard (30 calls)**: 8 searches + 8 visits + 6 computes + 8 Zotero ops
- **Deep (60 calls)**: 15 searches + 15 visits + 12 computes + 18 Zotero ops

Prioritize high-information-value calls. Ask: "Will this tool call meaningfully change my confidence level?"
