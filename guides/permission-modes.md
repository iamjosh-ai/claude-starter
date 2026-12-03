# Guide: Permission Modes

Permission modes control how much Claude Code can do without asking you. This is a reference: what each mode does, how to switch, how to write rules, and how to use the riskiest mode safely.

## The modes

| Mode | What it does | Use it for |
|---|---|---|
| `default` (Manual) | Asks before edits and commands that are not pre-approved. | Unfamiliar projects, learning what Claude does. |
| `acceptEdits` | Accepts file edits and common filesystem commands (`mkdir`, `touch`, `rm`, `rmdir`, `mv`, `cp`, `sed`) inside the working folder without asking; still asks for other commands. | Focused coding where you review the diff afterwards. |
| `plan` | Claude researches and proposes a plan without changing anything. | The start of any non-trivial task. |
| `auto` | A classifier reviews each action and blocks risky ones. Read-only actions and edits inside the working folder are auto-approved. | Everyday work once you trust your setup. |
| `dontAsk` | Never prompts: anything that would ask you is denied. Only file reads in the working folder and pre-approved tools run. | Locked-down or scripted runs with a tight allow list. |
| `bypassPermissions` | No prompts at all, including writes to `.git` and `.claude`. | Trusted tasks in a disposable or fully committed folder only. See the checklist below. |

Notes:

- `auto` is available on all plans and is the built-in starting mode for interactive terminal and VS Code sessions on version 2.1.283 and later. The docs state plainly that it "does not guarantee safety". You are still responsible for what runs.
- **Deny rules apply in every mode**, including `bypassPermissions`.
- Even in `bypassPermissions`, you are still prompted for explicit `ask` rules, for questions Claude asks you directly, and for `rm`/`rmdir` on critical paths.

## Switching modes

- **In a session:** press **Shift+Tab** to cycle through modes. The current mode shows near the input box.
- **Plan mode directly:** Shift+Tab, or type `/plan`.
- **At launch:** `claude --permission-mode <mode>`, for example `claude --permission-mode plan`.
- **Bypass at launch:** `claude --dangerously-skip-permissions` (the same as `--permission-mode bypassPermissions`).

## Setting a default

In your personal settings file, `~/.claude/settings.json` (`C:\Users\<you>\.claude\settings.json`):

```json
{
  "permissions": {
    "defaultMode": "auto"
  }
}
```

`defaultMode` is ignored in project settings; set it in your user settings.

## Allow, ask and deny rules

Rules decide what is pre-approved, what always prompts, and what is always blocked.

**Syntax:** `Tool` (the whole tool) or `Tool(specifier)` (matching uses). `*` is a wildcard.

**Order:** deny beats ask, ask beats allow. If any deny rule matches, the action is blocked, whatever else says.

Example `~/.claude/settings.json`:

```json
{
  "permissions": {
    "defaultMode": "auto",
    "allow": [
      "Bash(git status)",
      "Bash(git diff *)",
      "Bash(npm run test *)"
    ],
    "ask": [
      "Bash(git push *)"
    ],
    "deny": [
      "Read(./.env)",
      "Read(**/.env)",
      "Bash(rm -rf *)",
      "Bash(git push --force *)",
      "PowerShell(Remove-Item -Recurse *)"
    ]
  }
}
```

What each deny line does:

- `Read(./.env)`: blocks reading `.env` in the project root.
- `Read(**/.env)`: blocks reading any `.env` at any depth.
- `Bash(rm -rf *)`: blocks recursive force delete through the Bash tool.
- `Bash(git push --force *)`: blocks force pushes.
- `PowerShell(Remove-Item -Recurse *)`: blocks recursive deletes through the PowerShell tool. On Windows, Claude may use PowerShell instead of Bash (for example if Git for Windows is not installed), so write deny rules for both tools.

Good starter deny list: secrets files, recursive deletes, force pushes. Add anything you would never want run without you watching.

To stop anyone (including you, by accident) using bypass mode on a machine, add `"disableBypassPermissionsMode": "disable"` inside `"permissions"`.

## Bypass safety checklist

Use `bypassPermissions` only if you can tick every box:

- [ ] **Committed first.** `git status` is clean, so you can get back with git.
- [ ] **Trusted task.** You know exactly what you asked for, and it does not involve web content, downloaded files or other text that could carry hidden instructions.
- [ ] **Deny rules in place.** At minimum: secrets, recursive deletes, force push, for both Bash and PowerShell.
- [ ] **No secrets in the folder.** No `.env`, keys, credentials or personal documents in the working folder or its parents that Claude could reach.
- [ ] **Scoped folder.** Not your home folder, not a synced cloud drive, not anything you cannot rebuild.
- [ ] **You are around.** You will check in, and you will review the diff before pushing.

If any box is unticked, use `auto` or `acceptEdits` instead.

## What /rewind can and cannot undo

`/rewind` (also `/undo`, or press Esc twice) restores code and conversation to an earlier checkpoint.

- **It can undo:** changes made by Claude's file-edit tools.
- **It cannot undo:** anything done through Bash or PowerShell commands: deleted files, installs, database changes, pushes, network calls.
- It is not a replacement for git. Commit before risky work, and treat git as your real undo (see Module 07).

## Quick decision guide

| Situation | Mode |
|---|---|
| Starting something non-trivial | `plan` |
| Normal day-to-day work | `auto` |
| Rapid edits you will review as a diff | `acceptEdits` |
| New or sensitive project | `default` |
| Long trusted task, committed, deny rules set | `bypassPermissions`, with the checklist |
