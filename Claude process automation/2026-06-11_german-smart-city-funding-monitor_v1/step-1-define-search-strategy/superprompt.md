# Step 1: define-search-strategy

**Agent type**: Plan  
**Token budget**: low  
**Depends on**: none

## Goal

Define a precise, reusable search strategy for finding German Smart City funding — covering which platforms to search, which search terms to use, and what timeframe to consider.

## Context

The end goal is to compile a list of German cities/municipalities/regions that recently received significant funding for Smart City or related projects, so that a service provider can approach them with relevant offers. The research will be executed in the following steps (steps 2 and 3), so this step must produce actionable inputs for those.

## Instructions

1. Define the **timeframe** for "recently received funding": recommend a concrete window (e.g. past 18 months) and justify the choice.
2. List the **key German and EU funding programs** relevant to Smart City projects (e.g. Smart City Modellprojekte BMWSB, Digitalisierung kommunaler Verkehrsinfrastruktur, EFRE, Interreg, Horizon Europe, Bundesprogramm Ländliche Entwicklung, etc.). For each, note the administering body and whether it is still active.
3. List the **public platforms/databases** where awarded grants are officially published:
   - German federal: Förderdatenbank (foerderdatenbank.de), BMDV, BMWSB, BMI program pages
   - EU: Kohäsionsdatenfinder (kohesio.ec.europa.eu), CORDIS, EU Open Data Portal
   - State-level: list at least 3 Länder that publish their own grant registers
   - Press/news aggregators: relevant German news sources, official press portals (e.g. kommune21.de, eGovernment Computing, Heise iX kommunal)
4. Define **search term sets** in German and English for each platform type (database vs. news). Include synonyms: Smart City, Digitale Stadt, Digitale Verwaltung, Breitband, LoRaWAN, Sensorik, Verkehrssteuerung, digitale Infrastruktur, etc.
5. Define a **minimum relevance threshold**: what funding size (e.g. ≥ €500k) or program type qualifies as "major" for our purposes?
6. Output a structured strategy document (see Output format below) that steps 2 and 3 can use directly.

## Output format

```markdown
# Search Strategy: German Smart City Funding Monitor

## Timeframe
[start date] to [end date] — [rationale]

## Minimum funding threshold
[amount and rationale]

## Relevant funding programs
| Program name | Administering body | Status | Notes |
|---|---|---|---|

## Platforms to search

### Official funding databases
| Platform | URL | Search method | Notes |
|---|---|---|---|

### EU databases
| Platform | URL | Search method | Notes |
|---|---|---|---|

### State-level registers (top 3+)
| State | Platform | URL |
|---|---|---|

### News / press aggregators
| Source | URL | Search method |
|---|---|---|

## Search term sets

### For funding databases (German)
[comma-separated list]

### For news/press sources (German + English)
[comma-separated list]

## Exclusion criteria
[What to exclude — e.g. private companies, university research, non-German entities]
```

## Quality rubric

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| Coverage | At least 8 platforms listed across ≥3 categories | Fewer than 5 platforms, no EU sources |
| Search terms | At least 15 distinct German-language search terms across ≥4 semantic clusters | Generic terms only, no program-specific terms |
| Actionability | Every platform entry has a URL and a concrete search method | Platforms listed without URL or method |
