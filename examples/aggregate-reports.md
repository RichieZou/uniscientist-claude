# Example: Aggregating Multiple Research Reports

This walkthrough shows how `/aggregate` synthesizes multiple `/investigate` outputs into a stronger final report.

## Setup

First, run `/investigate` multiple times on the same question to get diverse reports:

```bash
# Run 1 — may emphasize theoretical foundations
/investigate "What are the most promising alternatives to transformer attention?"

# Save the output to a file
# (Claude typically saves to outputs/ or you can copy-paste)

# Run 2 — may emphasize recent empirical results
/investigate "What are the most promising alternatives to transformer attention?"

# Run 3 — may find different papers or take a different angle
/investigate "What are the most promising alternatives to transformer attention?"
```

Each run produces a different report because Claude's search queries, evidence paths, and synthesis vary. This is by design — just like UniScientist's multi-rollout strategy.

## Command

```
/aggregate outputs/attention-alt-run1.md outputs/attention-alt-run2.md outputs/attention-alt-run3.md
```

## What Happens

### Step 1 — Full Read-Through

Claude reads all reports and builds a content map:

```
Report 1 covers: Linear attention, State Space Models (Mamba), RWKV
Report 2 covers: Linear attention, Mamba, Hyena, RetNet
Report 3 covers: Mamba, RWKV, xLSTM, Mixture of Experts routing
```

### Step 2 — Content Clustering

```
┌─────────────────────┬─────────────────────────────────────┐
│ Topic Cluster       │ Covered By                          │
├─────────────────────┼─────────────────────────────────────┤
│ Linear Attention    │ Report 1 (detailed), Report 2       │
│ State Space Models  │ Report 1, Report 2, Report 3        │
│ RWKV                │ Report 1, Report 3                  │
│ Hyena               │ Report 2 only                       │
│ RetNet              │ Report 2 only                       │
│ xLSTM               │ Report 3 only                       │
│ MoE routing         │ Report 3 only                       │
└─────────────────────┴─────────────────────────────────────┘
```

### Step 3 — Conflict Resolution

When reports disagree, Claude resolves conflicts:

```
Conflict: Mamba performance on long sequences
  Report 1: "Mamba matches Transformer quality up to 1M tokens"
  Report 2: "Mamba shows degradation beyond 100K tokens in practice"

Resolution: Report 1 cites the original Mamba paper (theoretical);
  Report 2 cites independent reproduction studies (empirical).
  → Synthesized view: "Mamba theoretically supports long sequences
    but empirical reproductions show quality gaps beyond 100K tokens,
    suggesting the original results may not fully generalize."
```

### Step 4 — Synthesized Report

The final output integrates the best from all reports:

```markdown
# Alternatives to Transformer Attention: A Synthesis

## Executive Summary
[Integrated findings from all 3 reports]

## Linear Attention Mechanisms
[Best coverage from Report 1, supplemented by Report 2]

## State Space Models (Mamba)
[Merged from all 3 reports, conflicts resolved]

## Recurrent Approaches (RWKV, xLSTM)
[Combined from Reports 1 and 3]

## Other Approaches (Hyena, RetNet, MoE)
[Unique contributions from Reports 2 and 3]

## Comparative Analysis
[Table comparing all approaches — not in any single report]

## Synthesis & Outlook
[Novel conclusions drawn from the combination of all evidence]
```

## Why Aggregate?

| Single Report | Aggregated Report |
|---------------|-------------------|
| May miss relevant papers | Broader evidence coverage |
| One search path | Multiple diverse search paths |
| One perspective | Contradictions surfaced and resolved |
| Variable quality | Consistently higher quality |

This mirrors UniScientist's **test-time scaling** strategy: more rollouts + aggregation = better research quality.

## Tips

- **3 reports is a good minimum** — diminishing returns beyond 5
- Reports don't have to be from the exact same question — related questions work too
- You can aggregate reports from different depths (e.g., 2 standard + 1 deep)
- The aggregated report is typically **better than any individual report**
