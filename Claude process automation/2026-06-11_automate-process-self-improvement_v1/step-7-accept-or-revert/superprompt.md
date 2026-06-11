# Step 7: accept-or-revert

**Agent type**: claude  
**Token budget**: low (<2k)  
**Depends on**: step-6  
**Step type**: conditional  

**Condition**:  
- **ACCEPT**: net improvement ≥ minimum threshold AND no reject trigger fired → finalize changes, update skill metadata  
- **REJECT**: net improvement below minimum OR reject trigger fired → restore backup, loop back to step 3 with updated findings  

**Loop limit**: If this is iteration 3 or higher and the verdict is still REJECT → escalate to user rather than looping again.

---

## Goal

Make a binary, threshold-based decision to accept or reject the implemented changes. If accepting, finalize and document. If rejecting, restore the backup and provide targeted updated findings for the next hypothesis generation cycle.

---

## Context

This is the guard gate. The decision must be made strictly from the thresholds defined in step 4 — not from your personal judgment about whether the changes "seem good." Post-hoc rationalization (e.g., "the score went up slightly, let's call it a win") corrupts the improvement loop. If the thresholds were wrong, note that in the decision log and suggest revised thresholds for the next run, but still apply the original thresholds for this run.

If this is a REJECT and you loop back to step 3, you must provide specific updated findings. "The changes didn't work" is not a finding. "Hypothesis H2 was supposed to improve D3 by +1.5 but only produced +0.3 because [specific reason]" is a finding.

---

## Input

See `input.md`. Required before running:

| Input | Source | Format |
|---|---|---|
| Comparison report | step-6 output.md | full text |
| Success thresholds | step-4 output.md | min/target/reject thresholds |
| Backup path | step-1 output.md | folder path |
| Iteration count | this project's manifest.json (run_count) | integer |

---

## Instructions

### Path A: ACCEPT

1. Read the comparison report from step-6.
2. Confirm: net overall improvement ≥ minimum threshold AND no reject trigger fired.
3. If confirmed ACCEPT:
   a. Write "ACCEPTED" to output.md.
   b. Add a version comment to the first line of `.claude/skills/automate-process.md`: `<!-- Improved: YYYY-MM-DD, iteration N, delta +X.X/10 -->`.
   c. Update this project's `manifest.json`: set `"status": "complete"` and `"accepted": true`.
   d. Document what improved and why in output.md.
   e. Delete the improvement-loop iteration comment (don't leave scaffolding in the skill file).

### Path B: REJECT

1. Read the comparison report from step-6.
2. Confirm at least one reject trigger fired (dimension regression >0.5, or overall flat/worse).
3. Check iteration count:
   - If iteration ≥ 3: write "ESCALATE" verdict — do not loop. Explain to user what has been tried and what seems stuck.
   - If iteration < 3: proceed to step 4.
4. Write "REJECTED" to output.md.
5. Restore the backup:
   a. Copy files from `backups/<backup_name>/skills/` → `.claude/skills/` (overwrite current).
   b. Copy files from `backups/<backup_name>/templates/` → `Claude process automation/templates/` (overwrite current).
   c. Verify restoration by reading the first 5 lines of the restored skill file.
6. Produce updated findings for step 3's next iteration:
   - For each hypothesis that failed to improve its target dimension: explain WHY it failed (wrong assumption? wrong section targeted? too narrow a change?).
   - Suggest what to explore instead.
7. Loop instruction: "Return to step 3. Use the updated findings below instead of the original audit report."

---

## Output format

Save results to `output.md`:

```markdown
## Decision
[ACCEPTED / REJECTED / ESCALATED]

## Threshold evaluation
| Threshold | Value | Result | Met? |
|---|---|---|---|
| Minimum acceptable | [X.X] | [actual score] | YES/NO |
| Target | [X.X] | [actual score] | YES/NO |
| Reject trigger | [any dim < X.X] | [lowest dim delta] | FIRED/NOT FIRED |

## If ACCEPTED
What improved: [specific dimensions and behaviors]
What stayed flat: [dimensions that didn't move]
Recommendation: [what to tackle in the NEXT improvement cycle, if any]
Skill file updated: [YES — version comment added]

## If REJECTED
Restoration completed: [YES — list files restored]
Restoration verified: [YES — first 5 lines of restored file match backup]

### Updated findings for step 3 (iteration N+1)
[For each failed hypothesis: what was expected, what happened, why it likely failed, what to try instead]

### Loop instruction
Return to step 3, iteration [N+1]. Use these updated findings as the primary input.
```

---

## Quality rubric

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| Completeness | Decision is binary (ACCEPTED/REJECTED/ESCALATED); all threshold comparisons are filled in | Ambiguous verdict ("partial improvement, maybe keep some changes") |
| Accuracy | Decision follows strictly from threshold comparison, not from narrative judgment | Verdict contradicts the threshold math (e.g., "ACCEPTED" but minimum threshold not met) |
| Actionability | REJECTED path includes specific updated findings (not just "try again"); ACCEPTED path includes version comment in skill file | REJECTED with only "the changes didn't work well enough" as updated findings |

---

## Logging

Open `log.md` in this folder at the **start** of execution. Write a new row for every significant action as it happens.

**Minimum entries for this step:**
- The exact threshold arithmetic: show the numbers that led to ACCEPT or REJECT
- If REJECT path: which restore commands were run and whether they succeeded (verify restored content)
- If ACCEPT path: confirm version comment was added to the skill file
- If REJECT: for each failed hypothesis, the causal analysis (what assumption was wrong, what evidence contradicts it)
- Iteration count check: how you determined the current iteration number

| # | Timestamp | Action | Source / Tool used | Result / Decision made |
|---|---|---|---|---|
| 1 | HH:MM | Read comparison report | Read → step-6/output.md | Net delta: [+/-X.X] |
| 2 | HH:MM | Read thresholds | Read → step-4/output.md | Min=[X.X], reject-trigger=[X.X] |
| 3 | HH:MM | Threshold comparison | Arithmetic | [X.X] >= [X.X]? [YES/NO] → verdict: [ACCEPT/REJECT] |
| 4a | HH:MM | [If ACCEPT] Added version comment | Edit → `.claude/skills/automate-process.md` | Line 1 updated |
| 4b | HH:MM | [If REJECT] Restored skill file | Write → `.claude/skills/automate-process.md` | Content matches backup: [YES/NO] |
| ... | | | | |

---

## Git commit

After `output.md` passes the quality rubric and `log.md` is complete:

**If ACCEPTED:**
```bash
git add "Claude process automation/2026-06-11_automate-process-self-improvement_v1/step-7-accept-or-revert/"
git add ".claude/skills/"
git commit -m "feat(step-7): ACCEPTED — improvement cycle complete

Quality: [PASSED / PARTIAL]
Final score: [X.X/10] (delta: +[X.X])
Iteration: [N]
Changes kept: [list hypothesis IDs]"
```

**If REJECTED (backup restored):**
```bash
git add "Claude process automation/2026-06-11_automate-process-self-improvement_v1/step-7-accept-or-revert/"
git add ".claude/skills/"
git commit -m "feat(step-7): REJECTED — backup restored, looping to step-3

Quality: [PASSED / PARTIAL]
Iteration: [N]
Reason: [one-line summary of why threshold not met]
Next: re-hypothesize with updated findings"
```

Use prefix `wip` instead of `feat` if any rubric item is unchecked.
