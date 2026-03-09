---
name: aggregate
description: Synthesize multiple research reports into a single comprehensive report using UniScientist aggregation methodology. Reads report files, eliminates redundancy, reconciles conflicts, and produces a unified output.
args:
  - name: reports
    description: Paths to report files (space-separated) or a directory containing reports
    required: true
  - name: output
    description: Output file path for the aggregated report
    required: false
    default: aggregated-report.md
tags: [Research, Aggregation, Synthesis, UniScientist]
---

# /aggregate - Multi-Report Synthesis

Synthesize multiple research reports into a single comprehensive report.

## Workflow

1. **Read** all specified report files (or all `.md` files in the given directory)
2. **Cluster** reports by research question if they address different topics
3. **Analyze** overlap, complementarity, and conflicts across reports
4. **Synthesize** using the report-aggregation skill protocol:
   - Eliminate redundancy (keep strongest phrasing)
   - Reconcile conflicts (choose best-supported version)
   - Combine complementary ideas (integrate different approaches)
   - Preserve unique value (keep edge cases and caveats)
5. **Write** the aggregated report to the output path
6. **Verify** the output for internal consistency

## Usage Examples

```bash
# Aggregate specific report files
/aggregate report1.md report2.md report3.md

# Aggregate all reports in a directory
/aggregate outputs/investigate-*/report.md

# Specify custom output path
/aggregate report1.md report2.md custom-synthesis.md
```

## Output Format

The aggregated report follows the same structure as individual investigation reports but is more comprehensive. It never references or implies the existence of source reports.
