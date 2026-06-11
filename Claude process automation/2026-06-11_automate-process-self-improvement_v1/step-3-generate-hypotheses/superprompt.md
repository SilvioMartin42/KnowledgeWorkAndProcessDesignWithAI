# Step 3: generate-hypotheses

**Agent type**: Plan  
**Token budget**: medium (2–8k)  
**Depends on**: step-2 (and step-7 REJECT loop, carrying updated findings)  
**Step type**: sequential  

---

## Goal

Synthesize the audit findings from step 2 (or updated findings from a step 7 REJECT loop) into a structured, ranked table of improvement hypotheses — each with a falsifiable success criterion, estimated implementation complexity, and risk of regression.

---

## Context

You are a process architect generating testable hypotheses for skill improvement. A hypothesis is not a vague wish ("make rubrics better") — it is a specific, bounded change with a predicted measurable outcome ("replace vague completeness rubric criteria with field-count checks → D3 score improves by ≥1.5 points").

If this is a REJECT loop iteration (step-7 sent you back here), the input.md will contain updated findings that supersede the original audit. Use those instead of the original findings.

Hypotheses are implemented one at a time in step 5 and tested in step 6. Complexity matters: a high-complexity hypothesis that produces marginal improvement is a bad bet. A low-complexity hypothesis that addresses a critical finding is the best bet.

---

## Input

See `input.md`. Required before running:

| Input | Source | Format |
|---|---|---|
| Audit report | step-2 output.md | full text |
| Top-3 findings | step-2 output.md (or updated findings from step-7) | list |
| Iteration count | step-4 manifest.json (run_count field) | integer |

---

## Instructions

1. Read the audit report (and any updated findings from a prior REJECT iteration).
2. For each finding in the audit (critical + major), generate 1–2 hypotheses that directly address it. For minor findings, generate at most 1 hypothesis total.
3. For each hypothesis, fill in the table fields below.
4. Score each hypothesis on impact (expected D1–D4 score improvement) and effort (hours of editing work, 1=<30min, 3=<2h, 5=>2h).
5. Rank hypotheses by impact/effort ratio (highest first).
6. Flag any hypothesis with regression risk (could it break something that currently works?).
7. Do not generate more than 8 hypotheses total. If you have more than 8, merge related ones or cut the lowest-ranked.

### Hypothesis table fields

| # | Hypothesis | Addresses finding | Expected improvement | Complexity (1–5) | Regression risk | Success criterion |
|---|---|---|---|---|---|---|
| H1 | [specific change: what, where, how] | [finding ID] | [+X pts on D? dimension] | [1–5] | [low/med/high + reason] | [measurable, falsifiable] |

---

## Output format

Save results to `output.md`:

```markdown
## Iteration
Run [N] (iteration [N] of hypothesis generation)

## Hypothesis table
[full table as specified above]

## Recommended implementation order
[Top 3 hypotheses by impact/effort, with reasoning]

## Hypotheses to skip
[Any hypotheses NOT recommended for this iteration, with reasoning — e.g., high risk, marginal impact]

## Open questions
[Any ambiguities that the user should resolve in step 4 before implementing]
```

---

## Quality rubric

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| Completeness | Every critical/major finding from audit has ≥1 hypothesis addressing it | A critical finding with no corresponding hypothesis |
| Accuracy | Each hypothesis names the exact file, phase, or section it modifies | Hypothesis says "improve rubrics" without specifying which rubric in which file |
| Actionability | Success criterion for each hypothesis is falsifiable: a 3rd party could verify pass/fail | Success criterion uses words like "better", "clearer", "more useful" |

---

## Logging

Open `log.md` in this folder at the **start** of execution. Write a new row for every significant action as it happens.

**Minimum entries for this step:**
- How findings from step-2 were mapped to hypotheses: which findings were grouped, split, or skipped
- For each hypothesis: what the core assumption is and what evidence from the audit supports it
- The impact/effort scoring: what drove each score (not just the numbers)
- If this is a REJECT loop iteration: what changed vs. prior iteration and why

| # | Timestamp | Action | Source / Tool used | Result / Decision made |
|---|---|---|---|---|
| 1 | HH:MM | Read audit report | Read → step-2/output.md | Found [N] critical, [N] major findings |
| 2 | HH:MM | Mapped finding [ID] → H[N] | Reasoning | Grouped because [...] |
| 3 | HH:MM | Scored H[N] impact=[X] effort=[X] | Reasoning from audit data | Because [...] |
| ... | | | | |

---

## Git commit

After `output.md` passes the quality rubric and `log.md` is complete:

```bash
git add "Claude process automation/2026-06-11_automate-process-self-improvement_v1/step-3-generate-hypotheses/"
git commit -m "feat(step-3): generate-hypotheses — [N] hypotheses (iteration [N])

Quality: [PASSED / PARTIAL]
Hypotheses generated: [N]
Highest impact/effort: H[N] ([ratio])"
```

Use prefix `wip` instead of `feat` if any rubric item is unchecked.
