# Abductive Inference Methodology

## What Is Abductive Inference?

Abductive inference (inference to the best explanation) reasons from observations to the most likely explanation. Unlike deduction (certain conclusions from premises) or induction (generalizing from examples), abduction selects the hypothesis that best explains the available evidence.

## The Abductive Cycle

```
Observe → Hypothesize → Predict → Test → Update → Repeat
```

### 1. Observe

Gather initial evidence from tools:
- What do web search results say?
- What do academic papers report?
- What do computations reveal?

### 2. Hypothesize

Generate candidate explanations:
- H1: [Most likely explanation]
- H2: [Alternative explanation]
- H3: [Null/contrarian explanation]

### 3. Predict

For each hypothesis, predict what additional evidence you would expect:
- If H1 is true, we should find [X]
- If H2 is true, we should find [Y]
- If H3 is true, we should find [Z]

### 4. Test

Search for the predicted evidence:
- Design search queries that discriminate between hypotheses
- Look for evidence that would strongly favor one hypothesis over others
- Seek falsifying evidence, not just confirming evidence

### 5. Update

Revise hypothesis probabilities based on new evidence:
- Which hypothesis is now best supported?
- Has any hypothesis been effectively ruled out?
- Do remaining hypotheses need refinement?

### 6. Repeat

Continue until:
- One hypothesis clearly dominates (HIGH confidence)
- Evidence is saturated (new searches yield nothing new)
- Budget is exhausted (report best current hypothesis with caveats)

## Handling Contradictory Evidence

When evidence conflicts:

1. **Verify sources** — Is one source more authoritative?
2. **Check recency** — Has newer work superseded older findings?
3. **Examine conditions** — Do the conflicting results apply to different settings?
4. **Investigate methodology** — Are different measurement methods responsible?
5. **Report transparently** — If unresolved, present both sides with analysis

**Never silently ignore contradictions.** They often reveal the most interesting aspects of a research question.

## Confidence Framework

| Level | Criteria | Action |
|-------|----------|--------|
| **HIGH** | 3+ independent sources agree; computations verify; no contradictions | Ready to report |
| **MEDIUM** | 1-2 reliable sources; partial verification; minor contradictions resolved | Report with caveats |
| **LOW** | Indirect evidence only; significant contradictions; limited sources | Report as preliminary; suggest further investigation |
| **INSUFFICIENT** | No relevant evidence found | Cannot answer; identify what evidence is needed |

## Reasoning Chain Documentation

Track your reasoning explicitly:

```markdown
### Turn 1: Initial Hypothesis
- Hypothesis: [statement]
- Confidence: LOW
- Basis: [prior knowledge / initial assumption]

### Turn 2: After Web Search
- Evidence found: [summary with sources]
- Hypothesis update: [refined or unchanged]
- Confidence: LOW → MEDIUM
- Reason for update: [what evidence changed]

### Turn 3: After Paper Analysis
- Evidence found: [summary with sources]
- Hypothesis update: [further refined]
- Confidence: MEDIUM → HIGH
- Reason for update: [what evidence confirmed]
```
