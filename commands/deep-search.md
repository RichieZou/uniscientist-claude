---
description: Perform a focused, multi-query evidence search across web and academic sources with structured output.
agent: build
---

# /deep-search - Focused Evidence Search

Perform a deep, multi-angle search on "$1" using $2 sources (default: both).

Arguments:
- `$1`: Search topic or question (required)
- `$2`: Source types — web, scholar, or both (optional, default: both)

## Workflow

1. **Generate queries**: Create 3-5 complementary search queries from the topic
   - Different angles (technical, practical, historical, contrarian)
   - Mix broad and specific terms

2. **Execute searches**:
   - If sources includes "web": WebSearch for each query
   - If sources includes "scholar": WebSearch with "site:arxiv.org" + Zotero semantic search

3. **Visit top results**: WebFetch on the 5-10 most promising URLs
   - State extraction goal for each URL
   - Focus on factual content and specific evidence

4. **Structure findings**: Organize into evidence summary
   - Key findings with source attribution
   - Confidence assessment per finding
   - Contradictions or open questions

5. **Import to Zotero** (if academic sources found): Add key papers by DOI

## Output Format

```markdown
# Evidence Summary: [Topic]

## Key Findings
1. [Finding] — Source: [URL] (Confidence: HIGH/MEDIUM/LOW)
2. [Finding] — Source: [URL] (Confidence: HIGH/MEDIUM/LOW)
...

## Academic Sources
- [Paper title] (DOI: ...) — [Key contribution]
...

## Open Questions
- [Question that remains unanswered]
...

## Suggested Follow-Up
- [Specific investigation to pursue next]
```

## Usage Examples

```bash
# Search both web and academic
/deep-search "optimal power flow reinforcement learning"

# Web only
/deep-search "latest vLLM performance benchmarks" web

# Scholar only
/deep-search "attention mechanism alternatives transformers" scholar
```
