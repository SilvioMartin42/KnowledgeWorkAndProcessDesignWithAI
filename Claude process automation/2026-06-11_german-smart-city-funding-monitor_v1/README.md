# German Smart City Funding Monitor

## Problem statement

We want to monitor whether any German cities/municipalities/regions have recently received major funding with regard to Smart City projects or anything related. The idea is that we could perhaps approach them and offer our services.

Deliverable: a structured list with timeframe, funding amount, program name, and contact person (if easily identifiable), based on publicly available platforms.

## Process diagram

![Process Flow](process-diagram.svg)

## Steps

| # | Folder | Type | Agent | Budget | Depends on |
|---|---|---|---|---|---|
| 1 | [step-1-define-search-strategy/](step-1-define-search-strategy/) | sequential | Plan | low | — |
| 2 | [step-2-search-funding-platforms/](step-2-search-funding-platforms/) | parallel | general-purpose | high | step-1 |
| 3 | [step-3-search-news-announcements/](step-3-search-news-announcements/) | parallel | general-purpose | high | step-1 |
| 4 | [step-4-aggregate-and-deduplicate/](step-4-aggregate-and-deduplicate/) | sequential | claude | medium | step-2, step-3 |
| 5 | [step-5-identify-contacts/](step-5-identify-contacts/) | iterative | general-purpose | high | step-4 |
| 6 | [step-6-compile-final-report/](step-6-compile-final-report/) | sequential | claude | medium | step-4, step-5 |

## How to execute

1. Open each `step-N-*/` folder in the order above.
2. Read `superprompt.md` — it contains the full instructions for that step.
3. Fill in the required inputs in `input.md`.
4. Run the superprompt in a new Claude Code session (recommended agent type is noted in the superprompt header).
5. Save the results to `output.md` and tick the quality rubric.
6. Move to the next step once quality checks pass.

Steps 2 and 3 can be run in parallel (they are independent of each other).
