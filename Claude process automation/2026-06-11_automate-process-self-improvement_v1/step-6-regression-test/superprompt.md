# Step 6: regression-test

**Agent type**: claude  
**Token budget**: high (>8k)  
**Depends on**: step-5  
**Step type**: sequential  

---

## Goal

Re-run the `/automate-process` skill against the SAME canonical test problem used in step 2, score the output using the SAME four dimensions, and produce a rigorous before/after comparison that step 7 can use to decide ACCEPT or REJECT.

---

## Context

This is the falsification step. You are running a controlled experiment: one variable changed (the skill content), everything else is held constant (same test problem, same scoring rubric, same evaluator instructions). The comparison is only valid if you are strict about this.

Do NOT use a different test problem. Do NOT adjust the scoring criteria. Do NOT be generous with your scoring because you want the improvement to succeed — score as harshly as you did in step 2.

If the changes from step 5 broke something that was previously working, you MUST report it, even if the overall score improved. A regression is a regression regardless of net score.

---

## Input

See `input.md`. Required before running:

| Input | Source | Format |
|---|---|---|
| Modified skill file | `.claude/skills/automate-process.md` (now modified) | read the file |
| Test problem | "Analyze the competitive landscape for a B2B SaaS company entering the project management software market" | string — MUST be identical to step 2 |
| Baseline scores | step-4 output.md (copied from step 2) | D1–D4 scores |
| Change log | step-5 output.md | what changed and what to test for |
| Success thresholds | step-4 output.md | min/target/reject thresholds |

---

## Instructions

1. Read the modified `.claude/skills/automate-process.md` in full.
2. Read the change log from step-5 output.md to understand what specifically changed.
3. Re-run the same mental simulation as step 2: trace through phases 0–5 of the modified skill on the test problem. Predict what output each phase would now produce.
4. Score each of the four dimensions (D1–D4) on the 0–10 scale using the exact same criteria as step 2.
   - Score the CURRENT state of the skill, not what you hope it will produce.
   - Apply the same harshness level as step 2.
5. For each dimension, note: did the score go up, down, or stay flat compared to baseline? If down: this is a REGRESSION — flag it clearly.
6. Check each specifically-changed behavior from the step-5 handoff note. Did the change produce the intended effect?
7. Calculate net improvement: new overall score minus baseline overall score.
8. Apply the thresholds from step 4: which verdict does the result trigger (minimum / target / reject)?
9. Write the comparison report to `output.md`.

---

## Output format

Save results to `output.md`:

```markdown
## Test run: [date/time]
Test problem: [repeat test problem string]

## Dimension scores: before vs. after

| Dimension | Baseline | New score | Delta | Verdict |
|---|---|---|---|---|
| D1 Decomposition quality | X | X | +/- X | OK / REGRESSION |
| D2 Superprompt executability | X | X | +/- X | OK / REGRESSION |
| D3 Quality rubric rigor | X | X | +/- X | OK / REGRESSION |
| D4 Process structure fidelity | X | X | +/- X | OK / REGRESSION |
| **Overall** | **X.X** | **X.X** | **+/- X.X** | |

## Net improvement
Overall delta: [+/- X.X] points
Threshold comparison:
- Minimum acceptable ([X.X]): [MET / NOT MET]
- Target ([X.X]): [MET / NOT MET]
- Reject trigger ([any dimension < X.X]): [TRIGGERED / NOT TRIGGERED]

## Regression findings
[List any dimensions that decreased, with description of what regressed and why]
[If no regressions: "None detected"]

## Specifically-tested behaviors (from step-5 handoff)
| Behavior | Expected improvement | Observed | Verdict |
|---|---|---|---|
| ... | ... | ... | IMPROVED / NEUTRAL / WORSE |

## Recommendation for step 7
[ACCEPT / REJECT / PARTIAL — with reasoning]
[If REJECT: what the next iteration's hypothesis generation should focus on]
```

---

## Quality rubric

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| Completeness | All 4 dimensions re-scored; all specifically-tested behaviors evaluated | Any dimension un-scored; any step-5 behavior not evaluated |
| Accuracy | Scores are derived from simulating the current file, not from hope or extrapolation | Scores improved without a corresponding change in the file that would explain the improvement |
| Actionability | Step 7 can read this report and make the ACCEPT/REJECT decision without any further analysis | Report lists scores without a clear threshold-comparison verdict |

---

## Logging

Open `log.md` in this folder at the **start** of execution. Write a new row for every significant action as it happens.

**Minimum entries for this step — these are critical for the validity of the test:**
- Confirm which version of the skill file was read (first line / commit hash if available)
- Confirm the test problem string is identical to step 2 (copy both side by side in the log)
- For each D1–D4 score: the specific evidence from the file that drove the score, and whether the harshness level matched step 2
- For every behavior from the step-5 handoff: what you looked for, what you found, verdict
- Any case where you were tempted to score higher because you wanted the improvement to succeed — document and correct

| # | Timestamp | Action | Source / Tool used | Result / Decision made |
|---|---|---|---|---|
| 1 | HH:MM | Read modified skill file | Read → `.claude/skills/automate-process.md` | Version confirmed: [first line] |
| 2 | HH:MM | Verified test problem | step-2/input.md + this input.md | Match: [YES/NO] |
| 3 | HH:MM | Scored D1 (modified) | Skill PHASE 1 section | Score: [X], reason: [...], vs baseline [X] |
| 4 | HH:MM | Checked H[N] behavior | Skill [section] | [IMPROVED/NEUTRAL/WORSE] — evidence: [...] |
| ... | | | | |

---

## Git commit

After `output.md` passes the quality rubric and `log.md` is complete:

```bash
git add "Claude process automation/2026-06-11_automate-process-self-improvement_v1/step-6-regression-test/"
git commit -m "feat(step-6): regression-test — delta [+/-X.X]

Quality: [PASSED / PARTIAL]
Baseline: [X.X] → New: [X.X] (delta: [+/-X.X])
Regressions: [N — list dimensions] / None
Recommendation: [ACCEPT/REJECT]"
```

Use prefix `wip` instead of `feat` if any rubric item is unchecked.
