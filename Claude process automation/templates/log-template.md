# Log: Step [N] — [step-name]

**Date**: YYYY-MM-DD  
**Session start**: HH:MM  
**Agent type**: [claude / Explore / Plan / general-purpose]  
**Iteration**: 1 (increment if step has been re-run)

---

## Activity log

Write one row per significant action, in real time — not retrospectively.

| # | Timestamp | Action | Source / Tool used | Result / Decision made |
|---|---|---|---|---|
| 1 | HH:MM | Read input.md | Read tool → `step-N-name/input.md` | Key fields found: [...] |
| 2 | HH:MM | Read [file] | Read tool → `[path]` | Extracted: [...] |
| 3 | HH:MM | Decision: [option A vs B] | Reasoning from [source/section] | Chose [A] because [...] |
| 4 | HH:MM | Wrote output section "[name]" | Write/Edit tool | Saved to output.md |
| 5 | HH:MM | Quality rubric check | Self-evaluation against rubric | [PASSED / PARTIAL — details] |

---

## Information sources

One row per unique file, URL, or tool output that directly influenced this step's output or decisions.

| # | Source | Type | Consulted for | Key content extracted |
|---|---|---|---|---|
| 1 | `step-N-name/input.md` | local file | Input values | [...] |
| 2 | `[file path]` | local file | [purpose] | [...] |
| 3 | `[URL]` | web fetch | [purpose] | [...] |
| 4 | [tool name] | tool call | [purpose] | [...] |

---

## Decisions log

For each decision point where alternatives existed, document the reasoning.

### Decision 1: [decision title]
**Options considered**: [A], [B], [C]  
**Information consulted**: [source(s)]  
**Choice**: [A]  
**Reason**: [why A was chosen — cite specific evidence from sources]  
**Risk if wrong**: [what would break or be suboptimal]

---

## Deviations from superprompt

Any action that deviated from the superprompt instructions:

| # | Instruction (from superprompt) | What actually happened | Why |
|---|---|---|---|
| 1 | [original instruction text] | [what was done instead] | [reason] |

*(If no deviations: write "None.")*

---

## Completion

**Session end**: HH:MM  
**Status**: [ ] pending  [ ] in-progress  [ ] complete  [ ] failed  
**Quality rubric**: [ ] all passed  [ ] partial (see output.md)  
**Sources consulted**: [N total — N files, N web, N tools]  
**Git commit**: [ ] committed  [ ] pending
