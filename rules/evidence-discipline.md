# Evidence Discipline

## Core Principle

Every factual claim in a research report must be backed by verifiable evidence. This rule applies whenever UniScientist skills, commands, or agents are invoked.

## Source Attribution

- Every factual statement must cite its source (URL, DOI, or computation)
- Distinguish between: direct evidence, inferred conclusions, and assumptions
- Mark confidence levels: HIGH (multiple corroborating sources), MEDIUM (single reliable source), LOW (indirect evidence or reasoning)

## Search Discipline

- Never rely on a single search query; use at least 2-3 complementary queries
- Search both web and academic sources for scientific questions
- Visit primary sources when possible (original papers, official documentation)
- When using WebFetch, always state the specific extraction goal

## Computational Verification

- When claims involve quantitative values, verify through computation when feasible
- Show all calculation steps explicitly
- Use Bash (Python) for non-trivial computations — never mental arithmetic

## Hypothesis Tracking

- Explicitly state when and why a hypothesis changes
- Do not silently drop contradictory evidence
- When evidence conflicts, investigate the conflict rather than ignoring it
- Maintain a reasoning chain showing hypothesis evolution

## Report Integrity

- Aggregated reports must not invent information absent from source reports
- Preserve uncertainty rather than fabricating false confidence
- Clearly separate established facts from working hypotheses
- Never generate fabricated references or citations

## Prohibited Patterns

- Claiming facts without any source
- Ignoring contradictory evidence
- Performing calculations mentally instead of via code
- Stopping investigation prematurely when obvious questions remain
- Generating hallucinated references or citations
- Asserting HIGH confidence without multiple corroborating sources
