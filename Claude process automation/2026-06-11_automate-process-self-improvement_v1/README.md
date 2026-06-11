# automate-process Self-Improvement Loop

**Created:** 2026-06-11 · **Version:** v1  
**Problem:** Backup the `/automate-process` skill, audit its output quality, generate improvement hypotheses, implement selected ones, and verify measurable improvement before accepting changes.

---

## Why this process exists

The `/automate-process` skill is a generative tool — its output quality depends on how well the superprompt is written. This process treats the skill itself as a product: subject to audit, hypothesis-driven improvement, and regression testing before changes are accepted.

---

## Process overview

| Step | Name | Type | Agent | Goal |
|---|---|---|---|---|
| 1 | backup-snapshot | sequential | claude | Copy all skill + template files to a versioned backup |
| 2 | audit-quality | sequential | claude | Run skill on a test problem; score output on 4 rubric dimensions |
| 3 | generate-hypotheses | sequential | Plan | Synthesize findings into ranked improvement hypotheses |
| 4 | prioritize-select | conditional | claude | Impact/effort matrix; select hypotheses to implement (or terminate) |
| 5 | implement-changes | iterative | claude | Apply selected changes to original skill/template files |
| 6 | regression-test | sequential | claude | Re-run same test problem; compare before/after quality scores |
| 7 | accept-or-revert | conditional | claude | Accept improvements or restore backup; REJECT loops back to step 3 |

See [`process-diagram.svg`](process-diagram.svg) for the visual flow including the feedback loop.

---

## Test problem (canonical)

Used in steps 2 and 6 for consistent before/after comparison:

> "Analyze the competitive landscape for a B2B SaaS company entering the project management software market"

Use the **same problem** in both runs. Do not change it between step 2 and step 6.

---

## Execution guide

### Linear path (happy path)
1. Run `step-1-backup-snapshot/superprompt.md` → fills `step-1-backup-snapshot/output.md`
2. Run `step-2-audit-quality/superprompt.md` → fills `step-2-audit-quality/output.md`
3. Run `step-3-generate-hypotheses/superprompt.md` → fills `step-3-generate-hypotheses/output.md`
4. Run `step-4-prioritize-select/superprompt.md` → fills `step-4-prioritize-select/output.md`
   - If NO viable hypotheses → **TERMINATE** (document decision in output.md)
5. Run `step-5-implement-changes/superprompt.md` → modifies original skill files
6. Run `step-6-regression-test/superprompt.md` → fills `step-6-regression-test/output.md`
7. Run `step-7-accept-or-revert/superprompt.md` → either finalizes or restores backup
   - If REJECT → return to step 3 with updated findings, increment iteration counter

### Resuming
Check `manifest.json` for step statuses. Start from the first `"status": "pending"` step.

---

## Quality thresholds

A change is accepted (step 7 ACCEPT) when ALL of:
- Net quality score improvement ≥ +10% on at least 2 of 4 rubric dimensions
- No dimension regresses by more than 5%
- The step decomposition of the test problem remains sensible and complete

---

## Folder structure

```
2026-06-11_automate-process-self-improvement_v1/
├── README.md                    ← this file
├── process-diagram.svg          ← visual flow with feedback loop
├── manifest.json                ← process state tracker
├── step-1-backup-snapshot/
│   ├── superprompt.md
│   ├── input.md
│   ├── output.md
│   └── manifest.json
├── step-2-audit-quality/
├── step-3-generate-hypotheses/
├── step-4-prioritize-select/
├── step-5-implement-changes/
├── step-6-regression-test/
└── step-7-accept-or-revert/
```
