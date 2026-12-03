# Module 07: Git and GitHub

**Time:** about 20 minutes. **You will learn:** to use git as Claude's safety net and run a full pull request workflow from the terminal.

## Why it matters

Claude edits files fast. Most of the time that is great. Sometimes it goes down the wrong path, or a command it runs changes things you did not expect. You need an undo that covers everything.

Claude Code has `/rewind` (also `/undo`, or press Esc twice). It restores code and conversation to an earlier checkpoint. But it only tracks changes made by Claude's own file-edit tools. It does **not** undo the side effects of shell commands: a script that deleted files, a package install, a database migration. The docs are explicit that it is not a replacement for git.

Git is the real undo. If you commit before each piece of work, you can always get back to a known good state.

## The lesson

### The checkpoint habit

Before you ask Claude for anything non-trivial:

```powershell
git status
git add -A
git commit -m "Checkpoint before refactor"
```

Or just tell Claude: "Commit the current state as a checkpoint before you start." After the work, review with `git diff`. If it is wrong, `git restore .` (for unstaged changes) or `git reset --hard HEAD` (to throw away everything since the last commit; destructive, so be sure).

### Branches

A branch is a parallel line of work. Do each task on its own branch so `main` always works:

```powershell
git switch -c fix-login-timeout
```

When the work is done and reviewed, merge it (usually through a pull request). If it turns out to be a dead end, switch back to `main` and delete the branch. Nothing lost.

### Letting Claude write commits

Claude is good at commit messages because it has just seen the change. Ask: "Commit this with a clear message." It will look at the diff and write a summary. Read it before accepting. A good message says **why**, not just what.

### The gh CLI

`gh` is GitHub's official command line tool. It lets you and Claude manage repos, pull requests and issues without leaving the terminal. Install and sign in:

```powershell
winget install --id GitHub.cli
gh auth login
```

If winget fails, download the portable zip from github.com/cli/cli/releases and unpack it into `%LOCALAPPDATA%\Programs\gh`, then add its `bin` folder to your PATH.

The commands you will use most:

| Command | What it does |
|---|---|
| `gh auth login` | Sign in to GitHub (follow the prompts, browser login is easiest) |
| `gh repo create` | Create a GitHub repo, interactively, from your current folder |
| `gh pr create` | Open a pull request from your current branch |
| `gh issue view <number>` | Read an issue in the terminal |

Prefer `gh` over a GitHub MCP server. A CLI tool costs nothing until it is used and returns only what you asked for. Every connected MCP server costs context on every message (Module 09 covers this).

### The pull request workflow

1. Start from an up-to-date `main`.
2. Create a branch for the task.
3. Commit a checkpoint, then let Claude work.
4. Review the diff yourself. Commit.
5. Push and open a PR: `git push -u origin <branch>` then `gh pr create`.
6. Review the PR on GitHub (or ask your reviewer agent from Module 06 to review the branch).
7. Merge, then delete the branch.

A useful prompt: "Read issue 3 with gh, make a branch, fix it, commit, and open a PR that references the issue." Claude can do the whole loop. You stay in charge of the review and the merge.

## Exercise

1. Create the sandbox and make it a git repo:
   ```powershell
   New-Item -ItemType Directory -Force "$HOME\claude-learn\07-git-and-github"
   Set-Location "$HOME\claude-learn\07-git-and-github"
   git init
   claude
   ```
2. Ask Claude: "Create a small `notes.md` and a `README.md` for a to-do app idea, then commit them as the initial commit."
3. Ask Claude to make a branch called `add-priorities` and add a priorities section to `notes.md`. Ask it to commit with a message it writes.
4. See for yourself why git beats `/rewind`. Ask Claude: "Run a shell command that creates a file called `scratch.txt`." Then use `/rewind` to go back to before that request. Exit Claude and check: does `scratch.txt` still exist? (`Test-Path scratch.txt`)
5. Clean up with git: `git status` shows `scratch.txt` as untracked. Delete it with `Remove-Item scratch.txt`.
6. If you have `gh` installed and signed in, run `gh auth status`, then `gh repo create` and follow the prompts to create a **private** repo from this folder and push it.
7. Push your branch and run `gh pr create`. Open the PR in the browser and look at the diff.

## Check

- `$HOME\claude-learn\07-git-and-github` is a git repo with at least two commits (`git log --oneline`).
- A branch named `add-priorities` exists (`git branch`).
- At least one commit message was written by Claude and describes why, not only what.
- The learner can explain why `scratch.txt` survived `/rewind`.
- If step 6 was done: `gh auth status` shows a signed-in account and a private repo exists with an open PR from `add-priorities`.

## Level up (optional)

- Open an issue on your practice repo in the GitHub web UI. Then ask Claude: "Use gh to read issue 1, fix it on a new branch and open a PR that closes it."
- Ask Claude to explain `git reflog` and use it to recover a commit you "lost" with `git reset --hard`.

## Sources

- Claude Code documentation, code.claude.com: checkpointing and `/rewind` (tracks only Claude's file-edit tool changes, does not undo Bash side effects, not a replacement for git).
- GitHub CLI releases page, github.com/cli/cli/releases.
