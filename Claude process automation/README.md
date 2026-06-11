# Claude Process Automation

A framework for decomposing complex problems into step-wise, Claude-executable processes. Each problem run produces a self-contained project folder with superprompts, inputs, outputs, and a visual process diagram.

---

## Quick start

### Option 1 — Claude Code skill (recommended)
In any Claude Code session in this directory:
```
/automate-process <your problem description>
```

### Option 2 — PowerShell launcher
```powershell
.\launch-process.ps1 -Problem "your problem description"
```

### Option 3 — Manual
Open a new Claude Code session and paste the contents of `.claude/skills/automate-process.md` as your first message, followed by your problem description.

---

## Folder structure

```
Claude process automation/
├── README.md                        ← this file
├── launch-process.ps1               ← launcher script
├── templates/
│   ├── step-superprompt-template.md ← base template for step superprompts
│   └── quality-rubric-template.md   ← rubric design guide
└── YYYY-MM-DD_<title>_v1/           ← generated project folder (one per run)
    ├── README.md                    ← project overview & execution guide
    ├── process-diagram.svg          ← visual process flow with data labels
    ├── manifest.json                ← machine-readable process state
    ├── step-1-<name>/
    │   ├── superprompt.md           ← instructions for running this step
    │   ├── input.md                 ← input fields to fill before running
    │   ├── output.md                ← results + quality checklist
    │   └── manifest.json            ← step-level status tracker
    └── step-N-<name>/
        └── ...
```

---

## How to execute a process

1. Run `/automate-process <problem>` → Claude creates the project folder and all step files.
2. Open the generated `README.md` in the project folder to see the full step sequence.
3. Open `step-1-<name>/superprompt.md` — either:
   - Paste it into a new Claude Code session, or
   - Run `/automate-process-step` with the step folder path as argument
4. Fill in `step-1-<name>/input.md` with required inputs.
5. Run the superprompt and save results to `step-1-<name>/output.md`.
6. Check the quality rubric in `output.md` before proceeding to the next step.
7. Repeat for each step, using outputs from prior steps as inputs.

---

## Resuming a process

If you need to restart a session mid-process:
```
/automate-process <same problem description>
```
Claude will detect the existing folder and offer to resume from where you left off, reading `manifest.json` to determine step statuses.

---

## Versioning

Re-running the same problem creates `_v2`, `_v3`, etc. — prior runs are preserved. Use this to compare approaches or iterate on decomposition strategies.

---

## Skill file location

The core skill is at:
```
.claude/skills/automate-process.md
```
It is auto-loaded by Claude Code in this directory. To use it globally, copy it to `C:\Users\<you>\.claude\skills\`.

---

## Requirements

- Claude Code CLI or desktop app
- Working directory: `c:\00_istari_nosync\00_claude skills\`
- No external dependencies

---

## Files in this folder

| File | Purpose |
|---|---|
| `README.md` | This guide |
| `launch-process.ps1` | PowerShell launcher with interactive prompts |
| `templates/step-superprompt-template.md` | Template Claude uses per step |
| `templates/quality-rubric-template.md` | How to write good quality rubrics |
| `.claude/skills/automate-process.md` | The executable skill (one level up in `.claude/skills/`) |
