# Quality Rubric Design Guide

This guide explains how to write quality rubrics for process step superprompts. Good rubrics are the difference between a process that produces consistent results and one that drifts on every run.

---

## The three universal dimensions

Every step rubric must cover these three dimensions. The specific criteria will vary by step type.

### 1. Completeness
*Does the output contain everything required?*

**Good criterion**: "All five competitor profiles include: company name, pricing tier, target segment, key differentiator, and weakness."
**Bad criterion**: "The output is complete." ← untestable

### 2. Accuracy
*Are claims grounded in the provided inputs?*

**Good criterion**: "Every pricing figure cited has a traceable source in the input data. No figures are estimated or extrapolated without explicit labeling."
**Bad criterion**: "The output is accurate." ← untestable

### 3. Actionability
*Can the next step proceed without coming back with questions?*

**Good criterion**: "The handoff section names the specific fields the next step should use, with their exact values (not 'see above')."
**Bad criterion**: "The output is useful." ← untestable

---

## Step-type-specific rubric patterns

### Research / gather steps
| Dimension | Example criterion |
|---|---|
| Completeness | All N sources have been consulted; findings table has no empty cells |
| Accuracy | Each finding is quoted or paraphrased with source reference |
| Actionability | Findings are categorized by the taxonomy the next step expects |

### Analysis / synthesis steps
| Dimension | Example criterion |
|---|---|
| Completeness | Analysis addresses all dimensions specified in the goal |
| Accuracy | Conclusions are explicitly linked to evidence from prior step outputs |
| Actionability | Recommendations are ranked; top recommendation is unambiguous |

### Generation / creation steps
| Dimension | Example criterion |
|---|---|
| Completeness | All required sections/components are present and non-empty |
| Accuracy | Generated content is consistent with constraints listed in input.md |
| Actionability | Output is in the exact format the next step's superprompt expects |

### Validation / review steps
| Dimension | Example criterion |
|---|---|
| Completeness | Every item in the checklist has a pass/fail verdict with rationale |
| Accuracy | Issues are described precisely enough to fix without re-reading the original |
| Actionability | Each issue includes a suggested fix or a clear question to resolve it |

---

## Fail signals to watch for

A rubric is weak if any of these are true:
- The pass criterion uses vague words: "sufficient", "adequate", "thorough", "good"
- The fail signal is just the negation of the pass criterion
- You can't tell whether a real output passes or fails without re-reading the original instructions
- The rubric has fewer than 3 dimensions or more than 5 (sweet spot is 3–4)

---

## Iterative step rubrics

For steps that loop (iterate until a condition is met), add a fourth dimension:

| Dimension | Example criterion |
|---|---|
| Convergence | The output is measurably closer to the goal than the prior iteration; stagnation triggers exit |

---

## How Claude uses this rubric

At the end of each step, the agent fills in `output.md` with a quality check table:

```markdown
## Quality check
| Dimension | Pass? | Notes |
|---|---|---|
| Completeness | [x] | All 5 profiles complete |
| Accuracy     | [ ] | Competitor C pricing not sourced — marked as estimate |
| Actionability| [x] | Handoff section complete |
```

A step with any unchecked dimension should not advance. The agent must either fix the output or escalate to the user.
