# Step 2: search-funding-platforms

**Agent type**: general-purpose  
**Token budget**: high  
**Depends on**: step-1

## Goal

Search official German and EU funding databases to find cities/municipalities/regions that received Smart City funding within the defined timeframe.

## Context

This step runs in parallel with step 3 (news search). It covers the structured/official side: government grant registers, EU cohesion databases, and program-specific award lists. The output will be merged with step 3 results in step 4.

## Instructions

1. Load the search strategy from `../step-1-define-search-strategy/output.md`.
2. For each platform listed in the "Official funding databases" and "EU databases" sections of the strategy:
   a. Use a WebSearch or WebFetch tool to query the platform with the German-language search terms.
   b. Filter results to the defined timeframe and minimum funding threshold.
   c. For each hit, extract: **city/region**, **project name**, **funding amount**, **funding program**, **award date**, **source URL**.
3. Prioritize: Förderdatenbank, kohesio.ec.europa.eu, BMDV program awards, BMWSB Modellprojekte Smart Cities, and any Länder registers in the strategy.
4. Log every query you run (platform + terms used) so the audit trail is clear.
5. If a platform is inaccessible or returns no results, note it and move on — do not abort.
6. Collect all hits into the output table (see Output format).

## Output format

```markdown
# Step 2 Output: Official Funding Database Results

## Query log
| Platform | Search terms used | Result count | Notes |
|---|---|---|---|

## Funding records found
| City/Region | Project name | Program | Amount (€) | Award date | Source URL |
|---|---|---|---|---|---|

## Platforms with no results / inaccessible
[list]

## Notes / anomalies
[anything unusual found]
```

## Quality rubric

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| Query coverage | All platforms from step-1 strategy attempted | More than 2 platforms skipped without reason |
| Record completeness | Each record has city, program, and source URL at minimum | Records missing city or URL |
| Source traceability | Every record links to the specific award page or database entry | Generic homepage URLs only |
