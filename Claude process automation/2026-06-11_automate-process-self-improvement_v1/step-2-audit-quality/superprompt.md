# Step 2: audit-quality

**Agent type**: claude  
**Token budget**: high (>8k)  
**Depends on**: step-1  
**Step type**: sequential  

---

## Goal

Execute the `/automate-process` skill against the canonical test problem, then critically evaluate the quality of every artifact it produces — step decomposition, SVG diagram, per-step superprompts, quality rubrics — and produce a severity-ranked findings report.

---

## Context

You are auditing the `/automate-process` skill from the perspective of a skeptical senior process designer. The skill is supposed to decompose a problem into a Claude-executable step-wise process with superprompts, SVG diagrams, quality rubrics, and manifest files. Your job is not just to check if files were created — it is to challenge whether the output would actually work if someone tried to execute each step in a fresh Claude Code session.

The test problem is fixed (see input.md). Do NOT use a different problem — consistency with step 6 is critical for before/after comparison.

---

## Input

See `input.md`. Required before running:

| Input | Source | Format |
|---|---|---|
| Skill file | `.claude/skills/automate-process.md` | read the file |
| Test problem | "Analyze the competitive landscape for a B2B SaaS company entering the project management software market" | string |
| Backup path | step-1 output.md | string |

---

## Instructions

1. Read `.claude/skills/automate-process.md` in full.
2. Mentally simulate running the skill on the test problem: trace through each phase (0–5) and predict what output each phase would produce.
3. Score the skill against each of the four audit dimensions below (0–10 scale, 10 = excellent). Be harsh. A score of 7 means "good but with notable gaps"; 5 means "functional but significant issues."
4. For each dimension, list specific findings. A finding must: (a) name the exact phase/section it applies to, (b) describe the specific problem, (c) estimate severity (critical / major / minor).
5. After listing findings, synthesize: which 2–3 findings, if fixed, would produce the highest quality improvement?
6. Save your scores and findings to `output.md`.

### Audit dimensions

**D1 — Decomposition quality**: Does the skill reliably produce 3–8 steps with correct types (sequential/parallel/iterative/conditional)? Are the step boundaries natural? Would a different run produce a structurally different decomposition for the same problem?

**D2 — Superprompt executability**: Could a separate Claude agent execute each generated superprompt in a cold session (no prior context) and produce useful output? Are instructions specific enough? Are output formats defined?

**D3 — Quality rubric rigor**: Are the rubric dimensions concrete (testable pass/fail criteria)? Or are they vague ("completeness — all required fields are present")? Do they catch real failure modes?

**D4 — Process structure fidelity**: Does the SVG correctly reflect the step types and data flows? Does the manifest.json capture the right fields? Does the resume logic actually work?

---

## Output format

Save results to `output.md`:

```markdown
## Test problem
[repeat test problem string]

## Dimension scores
| Dimension | Score (0–10) | Confidence |
|---|---|---|
| D1 Decomposition quality | X | high/med/low |
| D2 Superprompt executability | X | ... |
| D3 Quality rubric rigor | X | ... |
| D4 Process structure fidelity | X | ... |
| **Overall** | **X.X** | |

## Findings

### Critical findings
[Each finding: Phase/Section → Problem description → Impact]

### Major findings
[...]

### Minor findings
[...]

## Top-3 highest-leverage findings
1. [finding] → [expected improvement if fixed]
2. ...
3. ...

## Baseline score for comparison
Overall: X.X/10 (stored here for step 6 to compare against)
```

---

## Quality rubric

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| Completeness | All 4 dimensions scored; ≥2 findings per dimension | Any dimension with 0 findings (audit was too lenient) |
| Accuracy | Each finding cites the exact phase/section it applies to | Vague findings like "the skill could be better" |
| Actionability | Top-3 findings each name what specifically needs to change | Findings that describe symptoms without pointing to root cause |

---

## Logging

Open `log.md` in this folder at the **start** of execution. Write a new row for every significant action as it happens.

**Minimum entries for this step:**
- The full read of `automate-process.md`: confirm which version/commit was read
- Each phase traced during mental simulation: what you predicted it would produce
- Every scoring decision for D1–D4: what evidence from the file drove the score
- Any section that was ambiguous: what you interpreted it as and why

| # | Timestamp | Action | Source / Tool used | Result / Decision made |
|---|---|---|---|---|
| 1 | HH:MM | Read skill file | Read → `.claude/skills/automate-process.md` | Version: [line 1 content] |
| 2 | HH:MM | Traced PHASE 0 | Skill file, lines N–N | Predicted output: [...] |
| 3 | HH:MM | Scored D1 | Skill file PHASE 1 section | Score: X/10, reason: [...] |
| ... | | | | |

Also log each **finding** as a decision: what evidence led to it, what severity was assigned and why.

---

## Git commit

After `output.md` passes the quality rubric and `log.md` is complete:

```bash
git add "Claude process automation/2026-06-11_automate-process-self-improvement_v1/step-2-audit-quality/"
git commit -m "feat(step-2): complete audit-quality

Quality: [PASSED / PARTIAL]
Overall score: [X.X/10]
Critical findings: [N] | Major: [N] | Minor: [N]"
```

Use prefix `wip` instead of `feat` if any rubric item is unchecked.
