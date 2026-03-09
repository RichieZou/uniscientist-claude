# UniScientist-Claude

> *Agentic Scientific Research for Claude Code*

UniScientist-Claude brings the [UniScientist](https://github.com/UniPat-AI/UniScientist) research methodology to [Claude Code](https://docs.anthropic.com/en/docs/claude-code). It enables Claude to conduct deep, evidence-driven scientific investigations using **Active Evidence Integration and Model Abduction**.

## What It Does

Instead of running a local 30B model with external APIs, UniScientist-Claude teaches Claude itself to be the research agent — using its native tools (WebSearch, WebFetch, Bash) plus Zotero MCP for paper management.

**Core Research Loop:**

```
State Hypothesis → Identify Evidence Gaps → Acquire Evidence (tools)
       ↑                                              │
       └──── Update Hypothesis via Abductive Inference ←┘
```

## Components

| Type | Count | Items |
|------|-------|-------|
| Skills | 3 | `agentic-research`, `report-aggregation`, `research-verification` |
| Commands | 4 | `/investigate`, `/aggregate`, `/deep-search`, `/verify-claim` |
| Agents | 3 | `research-investigator`, `report-synthesizer`, `evidence-scout` |
| Rules | 1 | `evidence-discipline` |

## Quick Start

### Install

```bash
git clone https://github.com/your-org/uniscientist-claude.git /tmp/uniscientist-claude
bash /tmp/uniscientist-claude/scripts/setup.sh
```

This merges skills, commands, agents, and rules into `~/.claude/` without conflicting with existing plugins (including Claude Scholar).

### Prerequisites

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) installed
- (Optional) [Zotero MCP](https://github.com/Galaxy-Dawn/zotero-mcp) configured for paper management

No additional API keys are needed — all tools are either built-in to Claude Code or provided by Zotero MCP.

### Usage

```bash
# Investigate a research question
/investigate "What are the state-of-the-art methods for multi-objective neural architecture search?"

# Quick investigation
/investigate "Current best ImageNet accuracy?" quick

# Deep investigation
/investigate "Can RL solve optimal power flow?" deep

# Aggregate multiple reports
/aggregate report1.md report2.md report3.md

# Quick evidence search
/deep-search "transformer attention alternatives"

# Verify a claim
/verify-claim "Vision transformers are more parameter-efficient than CNNs"
```

## How It Works

### Tool Mapping

UniScientist-Claude maps UniScientist's external tool suite to Claude's native capabilities:

| UniScientist Tool | Claude Code Equivalent |
|---|---|
| `search` (Serper API) | WebSearch (built-in) |
| `google_scholar` (Serper API) | WebSearch + Zotero semantic search |
| `visit` (Jina + OpenRouter) | WebFetch (built-in) |
| `python_interpreter` | Bash with Python (built-in) |
| — | Zotero MCP (extended capability) |

### Investigation Depth

| Depth | Tool Budget | Use When |
|-------|-------------|----------|
| `quick` | ~10 calls | Narrow questions, quick fact-finding |
| `standard` | ~30 calls | Most research questions (default) |
| `deep` | ~60 calls | Complex or controversial topics |

### Relationship to Claude Scholar

UniScientist-Claude complements Claude Scholar — it does not replace it:

```
Claude Scholar /research-init    →  Brainstorming, gap analysis, planning
UniScientist   /investigate      →  Deep evidence-driven investigation
Claude Scholar /analyze-results  →  Experiment result analysis
Claude Scholar ml-paper-writing  →  Paper writing
```

## Repository Structure

```
uniscientist-claude/
├── skills/
│   ├── agentic-research/          # Core research loop methodology
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── evidence-acquisition.md
│   │       ├── abductive-inference.md
│   │       └── tool-strategy.md
│   ├── report-aggregation/        # Multi-report synthesis
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── clustering-strategy.md
│   │       └── synthesis-protocol.md
│   └── research-verification/     # Claim verification
│       └── SKILL.md
├── commands/
│   ├── investigate.md             # /investigate — start agentic research
│   ├── aggregate.md               # /aggregate — synthesize reports
│   ├── deep-search.md             # /deep-search — focused evidence search
│   └── verify-claim.md            # /verify-claim — verify a claim
├── agents/
│   ├── research-investigator.md   # Full research loop agent
│   ├── report-synthesizer.md      # Report aggregation agent
│   └── evidence-scout.md          # Parallel evidence gatherer
├── rules/
│   └── evidence-discipline.md     # Evidence standards rule
├── scripts/
│   └── setup.sh                   # Installer
├── CLAUDE.md                      # Config (appended to ~/.claude/CLAUDE.md)
├── settings.json.template         # Settings template
└── README.md
```

## Acknowledgments

- [UniScientist](https://github.com/UniPat-AI/UniScientist) — Original research methodology and benchmarks
- [Claude Scholar](https://github.com/Galaxy-Dawn/claude-scholar) — Plugin architecture and integration patterns
- [Zotero MCP](https://github.com/Galaxy-Dawn/zotero-mcp) — Academic paper management

## License

MIT
