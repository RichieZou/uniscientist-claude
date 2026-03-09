---
name: verify-claim
description: Verify a specific claim or hypothesis by gathering supporting and contradicting evidence from web and academic sources. Produces a structured verdict with confidence assessment.
args:
  - name: claim
    description: The claim or hypothesis to verify
    required: true
tags: [Research, Verification, Evidence, UniScientist]
---

# /verify-claim - Claim Verification

Verify the claim: "$claim"

## Workflow

1. **Decompose** the claim into independently verifiable sub-claims
2. **Search** for evidence on each sub-claim:
   - Queries seeking supporting evidence
   - Queries seeking contradicting evidence
   - Academic sources via Zotero/WebSearch
3. **Visit** primary sources for detailed evidence extraction
4. **Evaluate** evidence quality (source authority, recency, specificity)
5. **Score** confidence for each sub-claim (HIGH/MEDIUM/LOW/INSUFFICIENT)
6. **Deliver verdict**: Supported / Partially Supported / Contradicted / Insufficient Evidence

## Usage Examples

```bash
/verify-claim "Vision transformers are more parameter-efficient than CNNs for ImageNet classification"

/verify-claim "Reinforcement learning can solve AC optimal power flow faster than interior point methods"

/verify-claim "GPT-4 achieves human-level performance on the bar exam"
```
