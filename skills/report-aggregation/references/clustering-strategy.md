# Clustering Strategy

## When Clustering Is Needed

Clustering is needed when aggregating reports from multiple investigations that may address different questions or sub-topics.

## Clustering by Research Question

Group reports that address the same core question:

1. Extract the main research question from each report
2. Compute semantic similarity between questions
3. Group reports with highly similar questions together
4. Reports on distinct questions form separate clusters

## Within-Cluster Balancing

When reports within a cluster vary in quality or depth:

- Identify the most comprehensive report as the "anchor"
- Map each other report's unique contributions relative to the anchor
- Weight contributions by evidence quality, not report length
- Discard reports with no unique value (pure subsets of better reports)

## Cross-Cluster Synthesis

When the user wants a unified report covering multiple related questions:

1. Synthesize within each cluster first
2. Identify connections between cluster topics
3. Build a higher-level narrative that connects the clusters
4. Ensure consistent terminology across the combined report
