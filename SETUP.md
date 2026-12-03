# SETUP.md: instructions for Claude

You are setting up Claude Code for a new user on Windows. They have a Claude Pro plan, a GitHub account, a Google account and Google Chrome. They already code. Follow the steps below in order.

## Rules for running this setup

- **Check before you install.** Every step starts with a check. If the thing is already installed and working, say "already installed" and move on. The user can run this setup more than once.
- **Use PowerShell** for commands. Refresh PATH after any install so new commands are found in the same session:
  `$env:PATH = [Environment]::GetEnvironmentVariable('PATH','Machine') + ';' + [Environment]::GetEnvironmentVariable('PATH','User')`
- **Never elevate yourself.** Use per-user installers (`--scope user` with winget). The one exception is Node.js, which only installs machine-wide: that is a YOUR TURN step where the user approves the Windows prompt. If any other install asks for admin rights, stop and tell the user.
- **YOUR TURN steps:** when a step needs the user to sign in or click something, stop. Show them a box headed `YOUR TURN` containing the exact command, which they type with a `!` prefix (e.g. `! gh auth login`) so it runs in this session. Wait for them to say done, then check that it worked.
- **Two failures, then move on.** If a step fails twice, record it as FAILED with the exact error, carry on with the next step, and include it in the final summary.
- **Never overwrite the user's files** without showing them what will change. Merge into existing config; don't replace it.
- Keep the user informed. Before each step, say one line about what's happening and why.

The kit lives in the current folder (the cloned `claude-starter` repo). Call it `$KIT`.

---

## Step 0: Welcome and permission modes

Tell the user, in plain words:

> Claude Code has permission modes that control how much it can do without asking you:
> - **Manual:** asks before every command and edit.
> - **Auto:** a safety check approves routine actions and blocks risky ones. This will be your everyday mode.
> - **Plan:** Claude researches and writes a plan, but can't change anything until you approve it.
> - **Bypass** (`claude --dangerously-skip-permissions`): never asks. Fast, but it means Claude can run any command. Only use it for trusted, well-understood tasks like this setup, ideally in a folder backed by git. Deny rules still apply in bypass mode, but `/rewind` cannot undo commands, only file edits.
>
> Press Shift+Tab in a session to switch modes. Module 0 of the course covers this properly.

Then state which mode this session is running in, and continue.

## Step 1: Prerequisites

1. **winget:** `winget --version`. It comes with Windows 10/11. If it's missing, tell the user to install "App Installer" from the Microsoft Store (YOUR TURN).
2. **Git for Windows:** `git --version`. If missing: `winget install --id Git.Git -e --scope user --accept-source-agreements --accept-package-agreements`. Explain that it gives Claude Code Git Bash and version control.
3. **Node.js LTS** (needed by some plugin hooks): `node --version` (want 18 or later). If missing: the winget Node.js package only installs machine-wide, so it needs an admin (UAC) approval. Make this a YOUR TURN step: the user runs `! winget install --id OpenJS.NodeJS.LTS -e --accept-source-agreements --accept-package-agreements` and approves the Windows prompt. If they have no admin rights, record it as FAILED and carry on.
4. **uv** (Python tool installer, used for NotebookLM): `uv --version`. If missing: `winget install --id astral-sh.uv -e --scope user --accept-source-agreements --accept-package-agreements`. If winget fails: `powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"`.
5. Refresh PATH, then check all four again.

## Step 2: VS Code and the Claude Code extension

1. Check: `code --version`. If missing: `winget install --id Microsoft.VisualStudioCode -e --scope user --accept-source-agreements --accept-package-agreements`, then refresh PATH.
2. Check the extension: `code --list-extensions` contains `anthropic.claude-code`. If not: `code --install-extension anthropic.claude-code`.
3. Tell the user: open VS Code, open a folder, and click the Claude icon in the sidebar (or press Ctrl+Shift+P and type "Claude Code") to get the chat panel with inline diffs. The terminal and VS Code share the same login and settings.

## Step 3: Plugins

1. Add the official marketplace (needed on a fresh machine): `claude plugin marketplace add anthropics/claude-plugins-official`. If it says it already exists, that's fine.
2. `claude plugin list`. For each plugin below that isn't listed, install it:
   - `claude plugin install superpowers@claude-plugins-official`
   - `claude plugin install mattpocock-skills@claude-plugins-official`
   - `claude plugin marketplace add JuliusBrussee/caveman` then `claude plugin install caveman@caveman`
3. `claude plugin list` again to confirm all three. Tell the user that plugins load in the **next** session, and what each one does in one line:
   - superpowers: brainstorm, plan, test and debug workflows
   - mattpocock-skills: grilling, TDD, bug diagnosis (run `/setup-matt-pocock-skills` once in each new repo)
   - caveman: terse replies that save tokens (starts on its own; type `/caveman` if it does not, and say "stop caveman" to go back)

## Step 4: GitHub CLI

1. Check: `gh --version`. If missing: `winget install --id GitHub.cli -e --scope user --accept-source-agreements --accept-package-agreements`, then refresh PATH.
   - If winget fails (sometimes on a permissions prompt): download the latest `gh_*_windows_amd64.zip` from https://github.com/cli/cli/releases/latest, extract it to `$env:LOCALAPPDATA\Programs\gh`, and add `$env:LOCALAPPDATA\Programs\gh\bin` to the user PATH with `[Environment]::SetEnvironmentVariable`.
2. Check sign-in: `gh auth status`. If not signed in:

   > **YOUR TURN:** type `! gh auth login`, choose GitHub.com, HTTPS, and "Login with a web browser". Copy the code it shows, paste it into the browser page, and approve. Tell me when it's done.

3. Check `gh auth status` again.

## Step 5: NotebookLM command line

1. Check: `notebooklm --version`. If missing: `uv tool install "notebooklm-py[browser]"`, then refresh PATH (uv tools live in `%USERPROFILE%\.local\bin`).
2. The first `notebooklm login` downloads its own Chromium browser (about 170 MB). If that download or browser fails, use the installed Chrome instead: `notebooklm login --browser chrome`.
3. Check sign-in with a real call: `notebooklm list`. (Don't rely on `notebooklm auth check`, which can report valid when the session is dead.) If it errors:

   > **YOUR TURN:** type `! notebooklm login`. A browser window opens. Sign in with your Google account, then wait until the terminal says the authentication was saved. Tell me when it's done.

4. Run `notebooklm list` again. An empty list is a pass.
5. Tell the user: when NotebookLM errors with "auth" or "CSRF" later, run `notebooklm login` again. It usually remembers you, so no password is needed.

## Step 6: Claude in Chrome

> **YOUR TURN:** open Chrome and install the **Claude in Chrome** extension from the Chrome Web Store (search "Claude in Chrome", publisher Anthropic). Sign in with your Claude account and pin the extension. Tell me when it's done.

Then tell them: in a new Claude Code session, run `/chrome` to connect and switch on "Enabled by default". They can also start a session with `claude --chrome`. This can't be checked from here; `/kit-check` reminds them.

## Step 7: Settings and status line

1. Copy `$KIT\config\statusline.ps1` to `$HOME\.claude\statusline.ps1` (create `$HOME\.claude` if needed).
2. Read `$KIT\config\settings.json`. Replace `__HOME__` with the user's home path using **forward slashes** (e.g. `C:/Users/sam`).
3. If `$HOME\.claude\settings.json` doesn't exist, write the result there.
   If it does exist, **merge**:
   - keep all existing keys
   - add any missing `permissions.deny` and `permissions.ask` entries
   - set `permissions.defaultMode` to `auto` only if it isn't already set
   - add `statusLine` only if it's missing
   Show the user a short diff of what changed.
4. Check that the file is valid JSON: `Get-Content $HOME\.claude\settings.json -Raw | ConvertFrom-Json`.
5. Explain in two lines: auto mode is now the default; deny rules block reading `.env` and key files, force pushes and wiping your home folder, even in bypass mode.

## Step 8: Kit skills

1. For each folder in `$KIT\skills\` (`make-me`, `learn`, `kit-check`), copy it to `$HOME\.claude\skills\<name>\`. If it's already there and different, overwrite it (the kit owns these three skills), and tell the user which ones you updated.
2. Copy `$KIT\course\` to `$HOME\.claude\skills\learn\course\` so `/learn` works from any folder.
3. Create the practice folder `$HOME\claude-learn\` and run `git init` in it, if it doesn't exist yet.

## Step 9: Summary and next steps

Print a table with one row per step: PASS / ALREADY INSTALLED / FAILED (with the error) / NEEDS YOU.

Then tell the user:

> Setup is complete. Next:
> 1. **Quit this session** (`/exit`) and start a fresh one with `claude` so the plugins and skills load.
> 2. Run **`/kit-check`** to confirm everything works.
> 3. Run **`/make-me`**: I'll interview you and write your personal Claude files (about 15 minutes).
> 4. Run **`/learn`** to start the course. Module 0 takes about 20 minutes.
>
> From now on, just run `claude` (auto mode). Only use `--dangerously-skip-permissions` for trusted tasks in a git-backed folder.
