# Step 6: compile-final-report

**Agent type**: claude  
**Token budget**: medium  
**Depends on**: step-4, step-5

## Goal

Produce the final, client-ready report listing German cities/municipalities/regions that recently received Smart City funding, enriched with contact information, ready for outreach use.

## Context

This is the terminal step. The audience is a sales/business-development team preparing outreach to these municipalities. The report should be easy to scan, prioritize the best leads, and give enough context to craft a relevant pitch.

## Instructions

1. Load:
   - `../step-4-aggregate-and-deduplicate/output.md` — canonical funding list
   - `../step-5-identify-contacts/output.md` — contact persons
2. Join the two datasets on city/region name.
3. **Prioritize leads**: rank each entry by outreach potential using:
   - Funding relevance (High > Medium > Low from step-4)
   - Contact confidence (High > Medium > Low from step-5)
   - Funding amount (larger = more resources available)
   - Recency (more recent = still in active implementation phase)
4. Write a **1-sentence pitch hook** per entry: why this city's funded project is a natural match for a Smart City service provider. Base it on the project name and program type.
5. Structure the output as three tiers:
   - **Tier 1 – Priority leads**: High relevance + High/Medium contact confidence
   - **Tier 2 – Secondary leads**: Medium relevance or Low contact confidence
   - **Tier 3 – Monitor**: Low relevance or no contact found (worth watching)
6. Include a **summary section** at the top: total cities, funding volume, date range, top 3 programs by frequency.
7. Flag any entries where the funding amount is unusually large (>€5M) with a note — these warrant a more tailored approach.

## Output format

```markdown
# German Smart City Funding Monitor — Final Report
*Generated: 2026-06-11 | Timeframe: [from step-1] | Minimum threshold: [from step-1]*

## Executive summary
- Cities/regions identified: N
- Total funding volume: €X
- Date range: [earliest] to [latest]
- Top programs: [top 3 by frequency]

---

## Tier 1 — Priority leads

| # | City/Region | Program | Amount (€) | Date | Contact name | Title | Email | Phone | Pitch hook |
|---|---|---|---|---|---|---|---|---|---|

---

## Tier 2 — Secondary leads

| # | City/Region | Program | Amount (€) | Date | Contact / Dept | Email | Pitch hook |
|---|---|---|---|---|---|---|---|

---

## Tier 3 — Monitor

| # | City/Region | Program | Amount (€) | Date | Notes |
|---|---|---|---|---|---|

---

## Large funding alerts (>€5M)
| City/Region | Amount | Program | Note |
|---|---|---|---|

---

## Data sources & methodology
[Brief paragraph on what was searched, timeframe, and any known gaps]
```

## Quality rubric

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| Tiering logic | Tier assignments match the relevance + confidence criteria defined above | High-relevance entries in Tier 2 or 3 without stated reason |
| Pitch hooks | Every Tier-1 entry has a distinct, project-specific pitch hook (not a generic sentence) | Generic hooks like "this city is digitalizing" |
| Completeness | All Tier-1 entries have name, email or phone, and source | Tier-1 entries with no contact information at all |
