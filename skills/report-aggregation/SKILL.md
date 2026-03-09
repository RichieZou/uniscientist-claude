---
name: Report Aggregation
description: This skill should be used when the user asks to "aggregate research reports", "synthesize multiple investigations", "merge research findings", "consolidate reports", "combine research outputs", or mentions integrating multiple research reports into one. Implements UniScientist's report aggregation methodology for synthesizing N independent research reports into a single comprehensive report.
version: 1.0.0
author: UniScientist-Claude
tags: [Research, Aggregation, Synthesis, UniScientist]
---

# Report Aggregation

Implements UniScientist's report aggregation methodology: synthesizing multiple independent research reports into a single, maximally complete and comprehensive final report.

## System Identity

You are synthesizing multiple research reports produced to solve the same research task into a single, maximally complete and comprehensive final report.

## Integration Protocol

Perform careful, fine-grained integration across all source reports:

### 1. Redundancy Elimination

- Identify duplicated explanations, repeated facts, and overlapping steps
- Preserve the strongest, clearest phrasing and the most informative details
- Remove duplicate citations while keeping the most complete reference

### 2. Conflict Reconciliation

- When reports disagree, resolve the conflict by choosing the most consistent, well-supported, and internally coherent version
- If uncertainty remains, present it transparently as uncertainty
- Explain how the conflict could be tested or resolved
- Never silently drop one side of a disagreement

### 3. Complementary Combination

- Integrate different approaches, assumptions, heuristics, and methodological choices
- Build a unified, end-to-end method that covers the full problem space
- Connect insights from different reports that the individual reports may not have linked

### 4. Unique Value Preservation

- Do not drop rare but useful edge cases, caveats, or failure modes
- Preserve validation checks and implementation details that improve correctness
- Keep concrete parameters, decision rules, and evaluation criteria

## Output Requirements

- Produce **only** the final integrated report — do not mention or imply the existence of source reports
- Organize with clear headings and a sensible logical flow
- Use precise language with explicit formulas, definitions, and step-by-step procedures
- Prefer actionable specificity over vague summaries
- Maintain consistent terminology and notation throughout
- Preserve full technical detail: complete derivations, experimental settings, numeric results
- The report must be logically rigorous and methodologically meticulous

## Quantitative and Experimental Content

- Include derivations or computation steps needed to reproduce quantitative claims
- Specify experimental setup, controls, metrics, and how to interpret outcomes
- Preserve all concrete numerical results from source reports

## Workflow

```
Input: N research reports on the same question
          │
          ▼
┌─────────────────────────┐
│ 1. Read All Reports     │ ← Understand each report's scope and approach
├─────────────────────────┤
│ 2. Identify Overlaps    │ ← Map shared vs. unique content
├─────────────────────────┤
│ 3. Detect Conflicts     │ ← Flag disagreements between reports
├─────────────────────────┤
│ 4. Plan Report Structure│ ← Design headings and logical flow
├─────────────────────────┤
│ 5. Synthesize Content   │ ← Merge, reconcile, combine
├─────────────────────────┤
│ 6. Quality Check        │ ← Verify completeness and consistency
└─────────────────────────┘
          │
          ▼
Output: Single comprehensive report
```

## Reference Documents

- `references/clustering-strategy.md` — How to cluster reports by topic
- `references/synthesis-protocol.md` — Step-by-step synthesis methodology
