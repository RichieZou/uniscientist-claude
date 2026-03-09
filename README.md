<div align="center">

# UniScientist-OpenCode

**Agentic Scientific Research for OpenCode**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![OpenCode](https://img.shields.io/badge/OpenCode-Plugin-blue?logo=data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cGF0aCBkPSJNMTIgMkM2LjQ4IDIgMiA2LjQ4IDIgMTJzNC40OCAxMCAxMCAxMCAxMC00LjQ4IDEwLTEwUzE3LjUyIDIgMTIgMnptMCA4YTIgMiAwIDEwMCA0IDIgMiAwIDAwMC00eiIgZmlsbD0id2hpdGUiLz48L3N2Zz4=)](https://opencode.ai)
[![UniScientist](https://img.shields.io/badge/Based_on-UniScientist-blue)](https://github.com/UniPat-AI/UniScientist)

Bring [UniScientist](https://github.com/UniPat-AI/UniScientist)'s research methodology into [OpenCode](https://opencode.ai) — no local model, no API keys, just `/investigate`.

</div>

> **Branch note:** This is the `opencode` branch. For the Claude Code version, see the [`main` branch](https://github.com/RichieZou/uniscientist-claude/tree/main).

---

## Why UniScientist-OpenCode?

UniScientist demonstrated that a 30B model can match frontier models on research benchmarks by formalizing scientific research as **Active Evidence Integration and Model Abduction**. But running it requires a local GPU, vLLM, and multiple API keys (Serper, Jina, OpenRouter).

**UniScientist-OpenCode eliminates all of that.** It teaches your AI model to follow the same agentic research loop — using only built-in tools and optional Zotero MCP. Works with any model provider (Anthropic, OpenAI, Google, local models).

```
┌─────────────────────────────────────────────────────┐
│                                                     │
│   State Hypothesis                                  │
│        │                                            │
│        ▼                                            │
│   Identify Evidence Gaps                            │
│        │                                            │
│        ▼                                            │
│   Acquire Evidence ──── WebSearch, WebFetch,        │
│        │                Zotero, Bash+Python          │
│        ▼                                            │
│   Abductive Inference                               │
│        │                                            │
│        ▼                                            │
│   Update Hypothesis ──► Repeat until converged      │
│                                                     │
└─────────────────────────────────────────────────────┘
```

## Quick Start

### Prerequisites

- [OpenCode](https://opencode.ai) installed
- *(Optional)* [Zotero MCP](https://github.com/Galaxy-Dawn/zotero-mcp) for paper management

### Install

```bash
git clone -b opencode https://github.com/RichieZou/uniscientist-claude.git /tmp/uniscientist-opencode
bash /tmp/uniscientist-opencode/scripts/setup.sh
```

The installer merges components into `~/.config/opencode/` non-destructively. It works alongside other plugins without conflicts.

### Usage

```bash
# Deep investigation on a research question
/investigate "Can reinforcement learning solve optimal power flow problems?"

# Quick fact-finding
/investigate "Current SOTA on ImageNet?" quick

# Exhaustive deep-dive
/investigate "What are the failure modes of RLHF?" deep

# Synthesize multiple research reports
/aggregate report1.md report2.md report3.md

# Focused multi-source evidence search
/deep-search "transformer attention alternatives"

# Fact-check a specific claim
/verify-claim "Vision transformers are more parameter-efficient than CNNs"
```

> See [`examples/`](./examples/) for complete walkthroughs.

---

## Components

### Commands

| Command | Description |
|---------|-------------|
| `/investigate "question" [depth]` | Run the full agentic research loop. Depth: `quick` (~10 tool calls), `standard` (~30, default), `deep` (~60) |
| `/aggregate file1 file2 ...` | Synthesize multiple reports into one — eliminates redundancy, resolves conflicts, preserves unique insights |
| `/deep-search "topic"` | Parallel multi-query evidence search with source diversity |
| `/verify-claim "claim"` | Decompose a claim into sub-claims, gather evidence, produce a verdict with confidence score |

### Skills

| Skill | Purpose |
|-------|---------|
| `agentic-research` | Core research loop: hypothesis -> evidence -> abduction -> update. Includes reference docs on evidence acquisition, abductive inference, and tool strategy |
| `report-aggregation` | Multi-report synthesis with clustering, conflict reconciliation, and complementary combination |
| `research-verification` | Structured claim verification with multi-dimensional evidence evaluation |

### Agents

| Agent | Mode | Purpose |
|-------|------|---------|
| `research-investigator` | subagent | Primary agent for the full research loop |
| `report-synthesizer` | subagent | Aggregation agent for multi-report synthesis |
| `evidence-scout` | subagent (haiku) | Lightweight parallel evidence gatherer for sub-questions |

Invoke agents with `@research-investigator`, `@report-synthesizer`, or `@evidence-scout` in OpenCode.

### Rules

| File | Purpose |
|------|---------|
| `rules/evidence-discipline.md` | Source attribution, search-before-claim, computational verification, no hallucinated citations |

Loaded via `instructions` in `opencode.json`.

---

## How It Works

### Tool Mapping

UniScientist-OpenCode replaces external API dependencies with built-in capabilities:

| UniScientist (External APIs) | UniScientist-OpenCode (Built-in) |
|---|---|
| `search` via Serper API | WebSearch (built-in) |
| `google_scholar` via Serper API | WebSearch + Zotero semantic search |
| `visit` via Jina + OpenRouter | WebFetch (built-in) |
| `python_interpreter` | Bash with Python (built-in) |
| — | Zotero MCP (paper import, full-text, citations) |

**Result**: Zero extra API keys needed.

### Investigation Depth

| Depth | Tool Budget | Best For |
|-------|-------------|----------|
| `quick` | ~10 calls | Narrow factual questions, quick lookups |
| `standard` | ~30 calls | Most research questions (default) |
| `deep` | ~60 calls | Complex, controversial, or multi-faceted topics |

### Differences from Claude Code Version

| Aspect | Claude Code (`main`) | OpenCode (`opencode`) |
|--------|---------------------|----------------------|
| Config dir | `~/.claude/` | `~/.config/opencode/` |
| Config file | `settings.json` | `opencode.json` |
| Rules | Loaded from `rules/` automatically | Via `instructions` in `opencode.json` |
| Agent invocation | Agent tool with `subagent_type` | `@agent-name` mention |
| Skill frontmatter | `name`, `description`, `tags`, `version`, `author` | `name`, `description`, `license`, `compatibility`, `metadata` |
| Command args | Claude-specific `args` YAML | `$1`, `$2`, `$ARGUMENTS` |
| Model provider | Anthropic only | Any provider (Anthropic, OpenAI, Google, local) |

---

## Repository Structure

```
uniscientist-claude/ (opencode branch)
├── skills/
│   ├── agentic-research/             # Core research loop
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── evidence-acquisition.md
│   │       ├── abductive-inference.md
│   │       └── tool-strategy.md
│   ├── report-aggregation/           # Multi-report synthesis
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── clustering-strategy.md
│   │       └── synthesis-protocol.md
│   └── research-verification/        # Claim verification
│       └── SKILL.md
├── commands/
│   ├── investigate.md
│   ├── aggregate.md
│   ├── deep-search.md
│   └── verify-claim.md
├── agents/
│   ├── research-investigator.md
│   ├── report-synthesizer.md
│   └── evidence-scout.md
├── rules/
│   └── evidence-discipline.md
├── examples/                         # Usage walkthroughs
│   ├── investigate-rl-opf.md
│   ├── verify-claim-vit.md
│   └── aggregate-reports.md
├── opencode.json                     # OpenCode configuration
├── scripts/
│   └── setup.sh                      # Non-destructive installer
└── README.md
```

## Acknowledgments

- [UniScientist](https://github.com/UniPat-AI/UniScientist) — Original research methodology and benchmarks
- [OpenCode](https://opencode.ai) — Open source AI coding agent
- [Zotero MCP](https://github.com/Galaxy-Dawn/zotero-mcp) — Academic paper management

## License

MIT
