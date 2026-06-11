# Step 5: implement-changes

**Agent type**: claude  
**Token budget**: medium (2–8k)  
**Depends on**: step-4  
**Step type**: iterative  

**Exit condition**: All selected hypotheses from step-4 have been implemented and verified present in the target files.

---

## Goal

Apply each selected hypothesis from step 4 as a precise, minimal edit to the target skill and template files. Produce a diff/change log that step 6 can use to understand exactly what changed.

---

## Context

You are editing the ORIGINAL skill files — not copies. The backup created in step 1 is the safety net; your edits here are intentional. Work ONE hypothesis at a time: implement it, verify it, then move to the next. Do not batch multiple hypotheses into a single edit if they touch the same section — interleaved changes make regression analysis impossible.

Be surgical. The implementation brief from step 4 defines what to change. Do not make improvements beyond the brief, even if you notice something tempting. Extra changes corrupt the test in step 6 (you won't know which change caused which effect).

If a hypothesis contradicts another hypothesis in the batch, stop and report the conflict — do not guess which takes priority.

---

## Input

See `input.md`. Required before running:

| Input | Source | Format |
|---|---|---|
| Implementation briefs | step-4 output.md | full text |
| Selected hypothesis IDs | step-4 output.md | list (e.g., H1, H3) |
| Backup path | step-1 output.md | folder path |
| Target files | listed in each brief | file paths |

---

## Instructions

For each selected hypothesis (in the order listed in step-4 output.md):

1. Re-read the implementation brief for this hypothesis from step-4 output.md.
2. Read the target file identified in the brief.
3. Locate the exact section specified in the brief. If the section cannot be found exactly, do NOT guess — write a conflict note in output.md and skip this hypothesis.
4. Apply the change using the Edit tool (prefer Edit over Write to minimize diff scope).
5. Immediately re-read the modified section to confirm the change was applied as intended.
6. Record the change in the change log (see output format).
7. Move to the next hypothesis.

After all hypotheses are processed:
8. Check the change log: if any hypothesis was skipped, note it and explain why.
9. Confirm the backup from step 1 is still intact (do not re-back up — just verify backup path exists).

---

## Output format

Save results to `output.md`:

```markdown
## Changes applied

### H?: [Hypothesis title]
**File**: [path]
**Section**: [heading or line reference]
**Change type**: [addition / replacement / deletion]
**Before** (key excerpt):
\`\`\`
[original text, truncated if long]
\`\`\`
**After** (key excerpt):
\`\`\`
[new text]
\`\`\`
**Verified**: [YES / NO — result of re-reading the section]

[Repeat for each hypothesis]

## Skipped hypotheses
[Any hypotheses that could not be applied, with reason]

## Change summary
- Total hypotheses selected: N
- Successfully applied: N
- Skipped: N
- Files modified: [list]
- Backup path (verify still exists): [path]

## Handoff to step 6
[Brief note on what changed and what the regression test should specifically look for]
```

---

## Quality rubric

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| Completeness | Every selected hypothesis has an entry in the change log (applied or skipped with reason) | A selected hypothesis with no log entry |
| Accuracy | "Before" and "After" excerpts in the log are actual file content, not paraphrases | Log entries describe the change without quoting actual before/after text |
| Actionability | The handoff note tells step 6 what specific behaviors to test for | Handoff says "test everything" without naming the changed behaviors |

---

## Logging

Open `log.md` in this folder at the **start** of execution. Write a new row for every significant action as it happens.

**Minimum entries for this step:**
- Every file read before editing: confirm the section to be changed exists exactly as the brief describes
- Every Edit/Write call: which hypothesis it implements, which file, which section
- Any ambiguity in an implementation brief: what the ambiguity was, how it was resolved
- Any conflict between hypotheses: what conflicted, which took priority and why
- Backup verification: confirm backup path still exists before making any edit

| # | Timestamp | Action | Source / Tool used | Result / Decision made |
|---|---|---|---|---|
| 1 | HH:MM | Read implementation briefs | Read → step-4/output.md | N briefs for H[IDs] |
| 2 | HH:MM | Verified backup exists | Glob/Read → [backup path] | [EXISTS / MISSING] |
| 3 | HH:MM | Read target section for H[N] | Read → [file]:[lines] | Found exact match: [excerpt] |
| 4 | HH:MM | Applied H[N] change | Edit tool → [file] | Changed: [brief description] |
| 5 | HH:MM | Verified change in file | Read → [file]:[lines] | Confirmed: [excerpt] |
| ... | | | | |

---

## Git commit

After `output.md` passes the quality rubric and `log.md` is complete:

```bash
git add "Claude process automation/2026-06-11_automate-process-self-improvement_v1/step-5-implement-changes/"
git add ".claude/skills/"
git commit -m "feat(step-5): implement-changes — [N] hypotheses applied

Quality: [PASSED / PARTIAL]
Files modified: [list]
Hypotheses applied: [H-IDs]
Skipped: [H-IDs if any, with reason]"
```

Note: `.claude/skills/` is included because this step modifies the original skill files, not just the project folder.

Use prefix `wip` instead of `feat` if any rubric item is unchecked.
