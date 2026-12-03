---
name: kit-check
description: Check that every part of the claude-starter kit is installed and working, and print PASS/FAIL per component with a fix for each failure. Use when the user runs /kit-check, says "check my setup", "is everything installed", "something's broken", or after running SETUP.md.
---

# kit-check

Run each check below in PowerShell. Read-only: **do not install or change anything**. Just report. Refresh PATH first:
`$env:PATH = [Environment]::GetEnvironmentVariable('PATH','Machine') + ';' + [Environment]::GetEnvironmentVariable('PATH','User')`

Run independent checks in parallel where you can.

| # | Component | Check | Pass when | Fix if failed |
|---|---|---|---|---|
| 1 | Claude Code | `claude --version` | prints a version | Rerun `irm https://claude.ai/install.ps1 \| iex`; make sure `%USERPROFILE%\.local\bin` is on PATH |
| 2 | Claude health | `claude doctor` | no errors reported | Follow what doctor says |
| 3 | Git | `git --version` | prints a version | `winget install --id Git.Git -e --scope user` |
| 4 | Node.js | `node --version` | v18 or later | `winget install --id OpenJS.NodeJS.LTS -e` (machine-wide; needs admin approval) |
| 5 | uv | `uv --version` | prints a version | `winget install --id astral-sh.uv -e --scope user` |
| 6 | VS Code | `code --version` | prints a version | `winget install --id Microsoft.VisualStudioCode -e --scope user` |
| 7 | VS Code extension | `code --list-extensions` | includes `anthropic.claude-code` | `code --install-extension anthropic.claude-code` |
| 8 | Plugins | `claude plugin list` | lists superpowers, mattpocock-skills, caveman | Rerun SETUP.md step 3 |
| 9 | GitHub CLI | `gh auth status` | logged in | `gh auth login` |
| 10 | NotebookLM | `notebooklm list` | returns without an auth error (an empty list is fine) | `notebooklm login`. Don't trust `notebooklm auth check` |
| 11 | Settings | parse `~/.claude/settings.json` with `ConvertFrom-Json` | valid JSON; `permissions.defaultMode` is `auto`; deny list present; `statusLine` set | Rerun SETUP.md step 7 |
| 12 | Status line script | `Test-Path ~/.claude/statusline.ps1` | True | Rerun SETUP.md step 7 |
| 13 | Kit skills | `Test-Path` for `~/.claude/skills/{make-me,learn,kit-check}/SKILL.md` and `~/.claude/skills/learn/course/00-orientation.md` | all True | Rerun SETUP.md step 8 |
| 14 | Practice folder | `Test-Path ~/claude-learn/.git` | True | `mkdir ~/claude-learn; cd ~/claude-learn; git init` |
| 15 | Personal files | `Test-Path` for `~/.claude/{CLAUDE,soul,identity,user,voice}.md` | all True | Run `/make-me` (counts as TODO, not FAIL) |
| 16 | Claude in Chrome | can't be checked from the shell | n/a | Remind: run `/chrome` in a session; it should show Connected |

## Output

A table: `# | Component | Result | Detail`. Results: PASS, FAIL, TODO (for 15) or MANUAL (for 16). For each FAIL, give the exact error line and the fix.

End with one line:
- everything passed: "All good. Next: `/learn`."
- otherwise: "N items need attention. Fix them above, or paste this table to whoever gave you the kit."
