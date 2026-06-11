# Step 4: prioritize-select

**Agent type**: claude  
**Token budget**: low (<2k)  
**Depends on**: step-3  
**Step type**: conditional  

**Condition**: If at least one hypothesis has impact > effort → proceed to step 5 (YES).  
If no hypothesis clears this bar → TERMINATE (NO). Document reasoning in output.md.

---

## Goal

Review the ranked hypothesis table from step 3, apply an impact/effort filter, select the hypotheses to implement in this iteration, define measurable success thresholds, and produce a clear implementation brief for step 5.

---

## Context

You are acting as a product owner deciding what to implement. You have limited "budget" for this improvement cycle: implement too many hypotheses at once and step 6 cannot isolate which change caused which improvement (or regression). The ideal batch size is 1–3 hypotheses.

The user may want to provide input here — if this is running interactively, show the hypothesis table and ask for confirmation before proceeding. If running autonomously, use the impact/effort ranking from step 3.

After selection, define the **success thresholds** used in step 7 to decide ACCEPT vs. REJECT. These thresholds must be set NOW, before seeing the test results, to avoid post-hoc rationalization.

---

## Input

See `input.md`. Required before running:

| Input | Source | Format |
|---|---|---|
| Hypothesis table | step-3 output.md | full table |
| Recommended order | step-3 output.md | list |
| Current overall score | step-2 output.md (Baseline score) | float X.X/10 |

---

## Instructions

1. Display the hypothesis table (or read it if running non-interactively).
2. Apply the filter: keep hypotheses where impact score > effort score. Discard the rest.
   - If zero hypotheses pass the filter: write "TERMINATE" verdict in output.md with reasoning. Stop.
3. From the passing hypotheses, select the top 1–3 by impact/effort ratio. Prefer batches where hypotheses address different dimensions (D1–D4) to maximize coverage.
4. For each selected hypothesis, produce an implementation brief (see output format).
5. Define three success thresholds for step 7:
   - **Minimum acceptable**: net overall score improvement ≥ +0.5/10
   - **Target**: net overall score improvement ≥ +1.0/10 with no dimension regressing
   - **Reject trigger**: any dimension score drops by >0.5/10 OR overall score is flat/worse
6. If running interactively, present the selection and thresholds to the user for approval before writing output.md.

---

## Output format

Save results to `output.md`:

```markdown
## Decision
[PROCEED / TERMINATE]

## Selected hypotheses
| # | Hypothesis | Impact | Effort | Addresses |
|---|---|---|---|---|
| H? | ... | ... | ... | D? |

## Hypotheses deferred
[List with reason: low impact, high risk, dependency on another hypothesis, etc.]

## Implementation brief (for step 5)

### H?: [Hypothesis title]
**File to modify**: [exact file path]
**Section to change**: [phase name / line reference / heading]
**Specific change**: [what to add, remove, or replace — be precise enough that step 5 can execute without re-reading this analysis]
**Do not touch**: [adjacent sections that must not change]

[Repeat for each selected hypothesis]

## Success thresholds (for step 7)
- Minimum acceptable: overall score ≥ [current + 0.5]
- Target: overall score ≥ [current + 1.0], no dimension drops
- Reject trigger: any dimension drops >0.5, or overall is flat

## Baseline scores (copy from step 2 for step 7 reference)
| Dimension | Baseline |
|---|---|
| D1 | X |
| D2 | X |
| D3 | X |
| D4 | X |
| Overall | X.X |
```

---

## Quality rubric

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| Completeness | Each selected hypothesis has a full implementation brief | Any brief missing "file to modify" or "specific change" fields |
| Accuracy | Success thresholds are derived from the actual baseline scores in step 2 | Thresholds are generic (e.g., "improve by at least a bit") |
| Actionability | Step 5 can start implementing without any further research or clarification | Implementation brief says "improve this section" without specifying what to write |

---

## Logging

Open `log.md` in this folder at the **start** of execution. Write a new row for every significant action as it happens.

**Minimum entries for this step:**
- Every hypothesis evaluated against impact > effort filter: result and reasoning
- For each hypothesis selected: why it was preferred over alternatives in the batch
- Threshold derivation: show the arithmetic from the baseline score
- If user was consulted: record exactly what was presented and what the user decided

| # | Timestamp | Action | Source / Tool used | Result / Decision made |
|---|---|---|---|---|
| 1 | HH:MM | Read hypothesis table | Read → step-3/output.md | [N] hypotheses, top: H[N] |
| 2 | HH:MM | Filter H[N]: impact=[X] > effort=[X]? | Comparison | [PASS/FAIL] — reason: [...] |
| 3 | HH:MM | Selected H[N] over H[M] | Impact/effort ratio | H[N] ratio=[X] vs H[M]=[X] |
| 4 | HH:MM | Calculated min threshold | Baseline [X.X] + 0.5 | Min = [X.X] |
| ... | | | | |

---

## Git commit

After `output.md` passes the quality rubric and `log.md` is complete:

```bash
git add "Claude process automation/2026-06-11_automate-process-self-improvement_v1/step-4-prioritize-select/"
git commit -m "feat(step-4): prioritize-select — [PROCEED/TERMINATE]

Quality: [PASSED / PARTIAL]
Selected: [H-IDs]
Thresholds: min=[X.X] target=[X.X] reject-trigger=[X.X]"
```

Use prefix `wip` instead of `feat` if any rubric item is unchecked.
