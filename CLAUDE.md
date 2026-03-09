## UniScientist-Claude

### Overview

UniScientist-Claude implements the UniScientist agentic research methodology as a Claude Code plugin. It enables Claude to conduct deep, evidence-driven scientific investigations using Active Evidence Integration and Model Abduction.

**Core Concept:** Iteratively acquire evidence (web search, academic search, webpage reading), derive formally-justified results (computation), and update hypotheses via abductive inference until a confident answer is reached.

### When to Use

| Scenario | Command |
|----------|---------|
| Open-ended research question | `/investigate "question" [quick/standard/deep]` |
| Synthesize multiple investigation reports | `/aggregate report1.md report2.md` |
| Quick evidence gathering on a topic | `/deep-search "topic"` |
| Verify a specific claim | `/verify-claim "claim"` |

### Skills (3)

| Skill | Purpose |
|-------|---------|
| `agentic-research` | Core research loop: iterative evidence gathering, abductive inference, tool-intensive investigation |
| `report-aggregation` | Multi-report synthesis: merge N independent research reports into one comprehensive output |
| `research-verification` | Claim verification: focused fact-checking workflow with confidence scoring |

### Agents (3)

| Agent | Purpose |
|-------|---------|
| `research-investigator` | Executes the full agentic research loop with iterative tool use |
| `report-synthesizer` | Combines multiple research reports into a unified synthesis |
| `evidence-scout` | Lightweight parallel evidence gatherer for sub-questions |

### Rules (1)

| Rule | Purpose |
|------|---------|
| `evidence-discipline` | Every claim must have source attribution; hypotheses must be explicitly tracked; contradictory evidence must not be silently ignored |

### Tool Mapping

Claude's native tools replace UniScientist's external API dependencies:

| Research Action | Tool | Notes |
|----------------|------|-------|
| Web search | WebSearch | Built-in, replaces Serper API |
| Academic search | WebSearch + Zotero | Zotero MCP for paper management |
| Webpage reading | WebFetch | Built-in, replaces Jina + OpenRouter |
| Computation | Bash (Python) | Built-in, replaces tool_code.py |
| Paper management | Zotero MCP | Extends UniScientist with citation management |
| Full-text reading | Zotero get_item_fulltext | Extends UniScientist with PDF analysis |

### Relationship to Claude Scholar

UniScientist-Claude complements (does not replace) Claude Scholar's research workflow:

```
Claude Scholar /research-init    →  Brainstorming, gap analysis, planning
UniScientist   /investigate      →  Deep evidence-driven investigation
Claude Scholar /analyze-results  →  Experiment result analysis
Claude Scholar ml-paper-writing  →  Paper writing
```

UniScientist-Claude adds deep, iterative, tool-heavy investigation of open-ended questions — a capability Claude Scholar's research-ideation does not cover.
