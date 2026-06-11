# Step 3: search-news-announcements

**Agent type**: general-purpose  
**Token budget**: high  
**Depends on**: step-1

## Goal

Search news sources, press portals, and municipality websites to find recent Smart City funding announcements for German cities/municipalities/regions.

## Context

This step runs in parallel with step 2. It covers the informal/media side: press releases, news articles, and official municipal announcements that may not yet appear in structured databases. Awards are often announced in the press before they appear in grant registers.

## Instructions

1. Load the search strategy from `../step-1-define-search-strategy/output.md`.
2. For each source listed in the "News / press aggregators" section of the strategy:
   a. Use WebSearch to query with the German news search terms, scoped to the defined timeframe.
   b. For each hit: extract **city/region**, **project name or description**, **funding amount** (if stated), **funding program** (if named), **announcement date**, **source URL**.
3. Also search directly for press releases on:
   - BMWSB (Federal Ministry): press releases tagged "Smart City" or "Modellprojekte"
   - BMDV: press releases tagged "Digitalisierung", "Breitband", "Verkehrsdigitalisierung"
   - Municipal association websites: Städtetag, Gemeindebund, Städte- und Gemeindebund
4. Use Google News / Bing News with the German-language search terms from step-1, filtered to the timeframe.
5. Log every query run (source + terms + date filter).
6. If a city appears multiple times in different articles about the same project, count it once and note the source count.
7. Do not include purely speculative or applied-but-not-awarded items — only awarded/confirmed funding.

## Output format

```markdown
# Step 3 Output: News and Press Announcement Results

## Query log
| Source | Search terms used | Date filter | Result count | Notes |
|---|---|---|---|---|

## Funding announcements found
| City/Region | Project description | Program (if named) | Amount (€) | Announcement date | Source URL |
|---|---|---|---|---|---|

## Sources with no results
[list]

## Notes / anomalies
[e.g., amounts not stated, conflicting figures in different articles]
```

## Quality rubric

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| Source diversity | Results drawn from ≥4 distinct sources | All results from a single aggregator |
| Award confirmation | Every record is a confirmed award, not an application | Items marked as "applied for" or "proposed" included |
| Date accuracy | Announcement date is the publication date of the article, not the project start | Dates missing or clearly wrong (e.g. future dates) |
