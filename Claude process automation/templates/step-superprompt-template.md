# Step [N]: [Step Name]

**Agent type**: [Explore | Plan | claude | general-purpose]
**Token budget**: [low (<2k) | medium (2–8k) | high (>8k)]
**Depends on**: [step IDs, e.g. "step-1, step-2" — or "none"]
**Step type**: [sequential | parallel | iterative | conditional]

---

## Goal

[1–2 sentences. What must this step accomplish? Be specific about the deliverable, not the activity.]

---

## Context

[What the agent needs to know about the broader process. Include:
- The overall problem being solved
- What prior steps produced (reference their outputs by name)
- Any constraints, assumptions, or domain knowledge relevant to this step
- What the next step(s) will need from this step's output]

---

## Input

Before running this step, ensure the following inputs are available in `input.md`:

| Input | Source | Format |
|---|---|---|
| [input name] | [step-N output / user-provided] | [MD / JSON / plain text / file path] |

---

## Instructions

Execute the following in order:

1. [Specific, unambiguous action. Start with a verb. Reference input fields by their exact names.]
2. [Next action. If conditional: "If [condition], do X; otherwise do Y."]
3. [Continue as needed. For iterative steps: "Repeat steps 2–4 until [exit condition]."]
4. [Final action: produce the output in the format specified below.]

---

## Output format

Save results to `output.md` using this exact structure:

```markdown
## [Section 1 name]
[content]

## [Section 2 name]
[content]
```

[Specify any additional output files, their names, and their formats.]

---

## Quality rubric

Score each dimension before marking this step complete. All three must pass.

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| [Completeness] | [All required fields are present and non-empty] | [Missing sections, placeholder text left in] |
| [Accuracy] | [Claims are grounded in inputs; no invented facts] | [Assertions not traceable to provided inputs] |
| [Actionability] | [Next step can start immediately using this output] | [Ambiguous handoffs; next step would need to ask clarifying questions] |

---

## Handoff notes

[What the next step(s) specifically need from this output. Be explicit about field names and formats so the next superprompt can reference them directly.]

---

## Logging

Open (or create) `log.md` in this step's folder at the **start** of execution. Write a new row in the activity table for every significant action as it happens — do not batch-write at the end.

**Minimum entries to log:**
- Every file read: path + key content extracted
- Every tool call: what was requested + key result
- Every decision with alternatives: options considered, choice made, reason
- Any deviation from superprompt instructions: what changed and why

Activity table format (copy into `log.md`):

| # | Timestamp | Action | Source / Tool used | Result / Decision made |
|---|---|---|---|---|
| 1 | HH:MM | Read input.md | Read tool | Key fields: [...] |
| 2 | HH:MM | Decision: A vs B | Reasoning from [source] | Chose A because [...] |

Also maintain an **Information sources** table in `log.md` — one row per unique file, URL, or tool output that shaped this step's output.

---

## Git commit

After `output.md` passes the quality rubric and `log.md` is complete, stage and commit this step's folder:

```bash
git add "PROJECT_DIR/step-N-<name>/"
git commit -m "feat(step-N): complete <step-name>

Quality: [PASSED / PARTIAL — list any unchecked rubric items]
Sources: [N files / N web / N tools consulted]"
```

Use prefix `wip` instead of `feat` if the quality rubric has unchecked items.
