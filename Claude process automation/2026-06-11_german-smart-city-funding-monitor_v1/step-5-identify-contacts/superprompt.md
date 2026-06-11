# Step 5: identify-contacts

**Agent type**: general-purpose  
**Token budget**: high  
**Depends on**: step-4

## Goal

For each city/region in the canonical funding list, find the most relevant contact person to approach with Smart City service offerings.

## Context

This is an iterative step — work through each city one by one. The goal is to identify who actually manages Smart City, digital infrastructure, or IT strategy in that municipality, since that is who a service provider would contact. Focus on publicly available information only.

## Instructions

For each city/region in `../step-4-aggregate-and-deduplicate/output.md` (canonical funding list):

1. Identify the **relevant department**: typically "Amt für Digitalisierung", "Smart City Büro", "Stabsstelle Digitalisierung", "IT-Amt", "Referat Stadtentwicklung und Digitalisierung", or equivalent.
2. Find the **contact person** via:
   a. Official city/municipality website (impressum, departments, press contacts)
   b. Project-specific press releases (often name the responsible official)
   c. LinkedIn (public profiles only — note but do not scrape)
   d. Published project documentation
3. For each city, record:
   - **Name** (if found)
   - **Title/Role**
   - **Department**
   - **Email** (if publicly listed)
   - **Phone** (if publicly listed)
   - **Source URL** where the contact was found
   - **Confidence**: High (direct contact page), Medium (press release mention), Low (inferred from org chart)
4. If no individual contact is found, record the department's general contact (email/phone).
5. If a city has no relevant department visible online, record "not found" and the city website URL.
6. Process all cities — do not skip. Mark each iteration as complete before moving to the next.
7. Log each lookup: city → source tried → result.

## Output format

```markdown
# Step 5 Output: Contact Persons

## Lookup log
| City/Region | Sources tried | Result |
|---|---|---|

## Contacts found
| City/Region | Name | Title | Department | Email | Phone | Confidence | Source URL |
|---|---|---|---|---|---|---|---|

## Contacts not found (department only)
| City/Region | Department | General contact | City website |
|---|---|---|---|

## Not found at all
| City/Region | Reason | City website |
|---|---|---|
```

## Quality rubric

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| Coverage | Every city in the canonical list has an entry (found, partial, or not-found) | Cities from step-4 missing from output entirely |
| Source quality | All contacts sourced from official city websites or official press releases | Contacts from non-authoritative or social-only sources without verification |
| Confidence labeling | Every contact entry has a confidence rating | Confidence column blank |
