# Step 1: backup-snapshot

**Agent type**: claude  
**Token budget**: low (<2k)  
**Depends on**: none  
**Step type**: sequential  

---

## Goal

Create a complete, timestamped backup of the `/automate-process` skill file and all its templates so that any future changes can be safely reverted without loss.

---

## Context

The `/automate-process` skill lives at `.claude/skills/automate-process.md`. Its supporting templates are in `Claude process automation/templates/`. This backup is the safety net for the entire improvement loop — if step 7 triggers a REVERT, this snapshot is what gets restored. It must be complete and independently runnable (i.e., the backup alone is enough to restore the skill to its pre-improvement state).

---

## Input

See `input.md`. Required before running:

| Input | Source | Format |
|---|---|---|
| Skill file path | known: `.claude/skills/automate-process.md` | file path |
| Templates folder path | known: `Claude process automation/templates/` | folder path |
| Backup root | known: `Claude process automation/backups/` | folder path |

---

## Instructions

1. Derive the backup folder name as: `backup_YYYY-MM-DD_HH-MM` using the current date and time.
2. Create the backup folder at `Claude process automation/backups/<backup_name>/`.
3. Create a subfolder `backups/<backup_name>/skills/` and copy `automate-process.md` into it.
4. Create a subfolder `backups/<backup_name>/templates/` and copy all files from `Claude process automation/templates/` into it.
5. Create `backups/<backup_name>/manifest.json` listing every backed-up file with its path, size, and SHA-256 hash (or last-modified timestamp if hashing is unavailable).
6. Verify the backup: confirm each file in the manifest exists at its backup path. If any file is missing, stop and report the error.
7. Write the backup folder path to `output.md`.

---

## Output format

Save results to `output.md`:

```markdown
## Backup location
`Claude process automation/backups/<backup_name>/`

## Files backed up
| Original path | Backup path | Size |
|---|---|---|
| ... | ... | ... |

## Verification
All N files verified present: [YES / NO — list any missing]

## Restore command
To restore: copy files from `backups/<backup_name>/skills/` → `.claude/skills/`
and from `backups/<backup_name>/templates/` → `Claude process automation/templates/`
```

Also write `manifest.json` in the backup folder.

---

## Quality rubric

| Dimension | Pass criterion | Fail signal |
|---|---|---|
| Completeness | All files in `.claude/skills/` and `Claude process automation/templates/` are present in backup | Any file missing from backup manifest |
| Accuracy | Backup manifest file count matches source folder file count | Count mismatch between source and backup |
| Actionability | Restore command in output.md is copy-pasteable and sufficient to fully restore | Restore requires additional research to execute |

---

## Logging

Open `log.md` in this folder at the **start** of execution. Write a new row for every significant action as it happens.

**Minimum entries for this step:**
- Every file path resolved: confirm it exists before operating on it
- The backup folder name derivation: timestamp used, final name chosen
- Every file copied: source path → destination path, success/failure
- The verification pass: which files were confirmed present

| # | Timestamp | Action | Source / Tool used | Result / Decision made |
|---|---|---|---|---|
| 1 | HH:MM | Resolved skill file path | Glob/Read | Found at: `.claude/skills/automate-process.md` |
| 2 | HH:MM | Derived backup name | System clock | `backup_YYYY-MM-DD_HH-MM` |
| 3 | HH:MM | Copied [file] | Write/PowerShell | Success / [error] |
| ... | | | | |

Also maintain an **Information sources** table — each source file that was read or copied.

---

## Git commit

After `output.md` passes the quality rubric and `log.md` is complete:

```bash
git add "Claude process automation/2026-06-11_automate-process-self-improvement_v1/step-1-backup-snapshot/"
git commit -m "feat(step-1): complete backup-snapshot

Quality: [PASSED / PARTIAL — list unchecked items]
Backup path: [path from output.md]
Files backed up: [N]"
```

Use prefix `wip` instead of `feat` if any rubric item is unchecked.
