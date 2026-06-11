# Step 4: aggregate-and-deduplicate

**Agent type**: claude  
**Token budget**: medium  
**Depends on**: step-2, step-3

## Goal

Merge and clean the raw funding records from steps 2 and 3 into a single, deduplicated, quality-checked list of German cities/municipalities/regions that received Smart City funding.

## Context

Steps 2 and 3 searched different source types independently and may have found overlapping records. This step produces the canonical list that feeds both the contact research (step 5) and the final report (step 6).

## Instructions

1. Load all records from:
   - `../step-2-search-funding-platforms/output.md`
   - `../step-3-search-news-announcements/output.md`
2. Merge into a single table. For each record: city/region, project name, program, amount (€), date, source URLs (may be multiple).
3. **Deduplicate**: if the same city + program appears more than once, merge the records and list all source URLs. Do not drop records silently — note each merge.
4. **Validate fields**:
   - Date: must fall within the timeframe defined in step-1.
   - Amount: must meet the minimum threshold from step-1. Flag records below threshold but keep them in a separate "below-threshold" table.
   - Program: must be a recognized funding program. Flag any unknown program names for manual review.
5. **Classify each record** by Smart City relevance:
   - High: explicitly named Smart City program, digital infrastructure, IoT/sensor, mobility platform
   - Medium: digitization of municipal services, broadband, e-government
   - Low: tangentially related (general IT modernization, etc.)
6. Sort the final table by date descending (most recent first), then by amount descending.
7. Output summary statistics: total records, unique cities, total funding volume (€), date range.

## Output format

```markdown
# Step 4 Output: Aggregated Funding List

## Summary statistics
- Total records: N
- Unique cities/regions: N
- Total funding volume: €X
- Date range: [earliest] to [latest]
- Sources: N from databases, N from news

## Canonical funding list
| # | City/Region | Project name | Program | Amount (€) | Date | Relevance | Source URLs |
|---|---|---|---|---|---|---|---|

## Below-threshold records (excluded from main list)
| City/Region | Amount (€) | Program | Reason excluded |
|---|---|---|---|

## Merge log (deduplicated entries)
| City/Region | Merged from | Notes |
|---|---|---|

## Flagged records (manual review needed)
| City/Region | Issue | Details |
|---|---|---|
```

## Quality rubric

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| Deduplication | No city+program pair appears more than once in the canonical list | Obvious duplicates present (same city, same amount, same date) |
| Relevance classification | Every record has a High/Medium/Low tag with a one-word reason | Relevance column blank or inconsistent |
| Traceability | Every record retains at least one source URL | Records with no source URL in the final list |
