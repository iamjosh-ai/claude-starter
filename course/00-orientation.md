# Module 00: Orientation

**Time:** about 20 minutes. **You will learn:** where to run Claude Code, how to drive a session, and how to keep it safe with permission modes and git.

## Why it matters

Claude Code is not a chat window. It reads your files, edits them and runs commands on your machine. That power is the point, and it is also the risk. Ten minutes spent learning the controls (where you run it, what it may do without asking, how you undo) saves you from the two classic beginner mistakes: approving every prompt blindly, or being so cautious that Claude cannot get anything done.

## The lesson

### Two front ends, one engine

You can run Claude Code in a terminal or inside VS Code. Both use the same engine, settings, skills and CLAUDE.md files.

**Terminal.** Open PowerShell (or Windows Terminal), move into a folder and start a session:

```powershell
cd $HOME\some-project
claude
```

Claude works in the folder you started it from. Start it in the project root, not in your home folder.

**VS Code extension.** Install "Claude Code" (id `anthropic.claude-code`, needs VS Code 1.94 or later) from the Extensions view (Ctrl+Shift+X). Then:

1. **File > Open Folder** and open your project. Claude works in the open folder.
2. Click the **Spark icon** in the editor toolbar (top right of the editor) to open the Claude panel.
3. When Claude edits a file, you get an **inline diff** you can accept or reject.
4. Select some code and press **Alt+K** to insert an @-mention reference to that file and line range (for example `@app.py#5-10`) into your prompt.

Pick one as your daily driver. Many coders live in VS Code for diffs and use the terminal for quick jobs and scripts.

### Talking to Claude

Type plain English. Two extras you will use constantly:

- `@path\to\file` points Claude at a specific file.
- Slash commands start with `/`. Type `/` on its own to see the list. Useful first ones:

```text
/help      what is available
/usage     how much of your plan you have used
/model     switch model
/plan      switch to plan mode
/clear     start a fresh conversation
/rewind    roll back to an earlier checkpoint (also Esc Esc)
```

### Permission modes

Permission modes decide what Claude may do without asking you. Press **Shift+Tab** to cycle through them mid-session; the current mode shows near the prompt.

| Mode | What it does | Use it for |
|---|---|---|
| Manual (default) | Asks before edits and commands | Unfamiliar code, learning |
| acceptEdits | Edits files and runs common file commands (`mkdir`, `mv`, `cp`, `rm` and similar) in the project without asking; still asks for other commands | Focused edit sessions |
| plan | Reads and plans only, changes nothing | Start of every real task (Module 01) |
| auto | A classifier reviews each action and blocks risky ones; reads and in-folder edits are auto-approved | Your daily driver |
| bypassPermissions | No prompts at all | Trusted scripts only |

**auto is the daily driver.** It is the built-in starting mode for interactive terminal and VS Code sessions on recent versions. To make it your default everywhere, add this to `~/.claude/settings.json` (it is ignored in project settings):

```json
{
  "permissions": { "defaultMode": "auto" }
}
```

The official docs are blunt: auto mode "does not guarantee safety". It reduces prompts; it does not replace your judgement.

**bypassPermissions** is started with:

```powershell
claude --dangerously-skip-permissions
```

Use it only for trusted, known scripts, such as this kit's SETUP run. Read the warnings before you do:

- **Deny rules still apply** in every mode, including this one. That is your safety net, so it is worth having a few (for example `Bash(rm -rf *)` or `Read(**/.env)`).
- Claude may write anywhere in the folder without asking, including `.git` and `.claude`.
- **`/rewind` does not undo Bash side effects.** It only tracks changes made by Claude's own file-edit tool. A deleted folder or a `git push` stays done.
- **Commit first.** Git is your real undo button.

### The git checkpoint habit

Before you hand Claude any non-trivial job, commit:

```powershell
git add -A
git commit -m "checkpoint before Claude"
```

If the result is wrong, `git diff` shows exactly what changed and `git restore .` throws it away. `/rewind` is handy for quick conversational undo, but the docs say it is not a replacement for git.

## Exercise

Do this in a sandbox folder, never in real work.

1. Create the sandbox and a git repo:
   ```powershell
   mkdir $HOME\claude-learn\00-orientation
   cd $HOME\claude-learn\00-orientation
   git init
   "hello" | Out-File -Encoding utf8 notes.txt
   git add -A; git commit -m "checkpoint"
   ```
2. Start `claude` in that folder (or open it in VS Code and click the Spark icon).
3. Type `/` and scroll the command list. Run `/usage`.
4. Press Shift+Tab until you reach **plan** mode. Ask: "Plan how you would add a README.md describing this folder." Confirm Claude does not create the file.
5. Shift+Tab to **auto** mode. Ask Claude to create `README.md` with a one-paragraph description.
6. Exit Claude (`/exit` or Ctrl+C twice) and run `git status` and `git diff`. Commit the change with the message `add readme`.
7. In your own words, write a line at the bottom of `notes.txt` explaining when you would use `--dangerously-skip-permissions`. Commit it.

## Check

- `$HOME\claude-learn\00-orientation` is a git repo with at least three commits (`git log --oneline`).
- `README.md` exists and describes the folder.
- `notes.txt` contains a sentence on when bypass mode is acceptable, mentioning trusted scripts.
- Learner can name the key that cycles permission modes (Shift+Tab).
- Learner can explain in one sentence why `/rewind` is not enough after a Bash command, and what to do instead (commit first, use git).
- Learner can state that deny rules still apply in bypass mode.

## Level up (optional)

- Add a deny rule such as `Read(**/.env)` to `~/.claude/settings.json` and confirm Claude refuses to read a dummy `.env` in the sandbox.
- Try the VS Code inline diff: ask for an edit, reject it, then ask again and accept it.
- Run `claude doctor` and read what it reports.

## Sources

- Overview: https://code.claude.com/docs/en/overview
- Quickstart: https://code.claude.com/docs/en/quickstart
- VS Code extension: https://code.claude.com/docs/en/vs-code
- Permission modes: https://code.claude.com/docs/en/permission-modes
- Permissions and rules: https://code.claude.com/docs/en/permissions
- Checkpointing and /rewind: https://code.claude.com/docs/en/checkpointing
- Commands: https://code.claude.com/docs/en/commands
