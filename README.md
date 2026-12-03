# claude-starter

A Claude Code starter kit and intro course for Windows. You install Claude Code yourself (one command), then Claude installs and configures everything else, and teaches you how to use it.

## What you get

- **Claude Code** in the terminal and in VS Code
- **Plugins:** superpowers (plan, build, test, debug workflows), Matt Pocock's skills (grilling, TDD, diagnosis), caveman (shorter replies, fewer tokens)
- **NotebookLM** from the command line, for research that keeps source text out of Claude's context
- **GitHub CLI** (`gh`) and **Claude in Chrome** (browser automation)
- **A status line** showing model, context used and plan usage
- **Safe defaults:** auto mode as your everyday permission mode, plus deny rules for destructive commands and secret files
- **Three skills of your own:**
  - `/make-me`: Claude interviews you and writes your personal `CLAUDE.md`, `soul.md`, `identity.md`, `user.md` and `voice.md`
  - `/learn`: an interactive 11-module course, taught inside Claude Code
  - `/kit-check`: checks every part of the install and prints pass or fail

## Before you start

You need:
- Windows 10 (1809 or later) or Windows 11
- A Claude **Pro** plan (or higher)
- A **GitHub** account, a **Google** account (for NotebookLM) and **Google Chrome**

## Install

**1. Install Claude Code.** Open PowerShell and run:

```powershell
irm https://claude.ai/install.ps1 | iex
```

Close and reopen PowerShell, then check it worked:

```powershell
claude --version
```

If `claude` is not found, add `%USERPROFILE%\.local\bin` to your PATH and reopen PowerShell.

**2. Get this kit.** If you have Git:

```powershell
cd $HOME
git clone https://github.com/iamjosh-ai/claude-starter.git
cd claude-starter
```

No Git yet? Download the ZIP from the green **Code** button, extract it to `C:\Users\<you>\claude-starter`, and `cd` into it.

**3. Let Claude do the rest.** Read the box below, choose a mode, then type `run SETUP.md`.

> **Choosing how to run setup**
>
> - **Fast (bypass mode):** `claude --dangerously-skip-permissions`
>   Claude runs every install step without asking you first. Use this only for a script you trust, like this one. Bypass mode lets Claude run *any* command, so never use it as your everyday mode. You can read `SETUP.md` first to see exactly what it will do.
> - **Careful (manual mode):** `claude --permission-mode default`
>   Claude asks before each command. Slower, but you see and approve every step.
>
> Either way, setup stops at a few **YOUR TURN** steps where you sign in to something. Claude can't do those for you.

**4. Then:**
- `/kit-check` confirms everything installed
- `/make-me` personalises Claude to you (about 15 minutes)
- `/learn` starts the course

## Updating

```powershell
cd $HOME\claude-starter
git pull
claude
```

Then type `run SETUP.md` again. Setup skips anything already installed.

## The course

| # | Module |
|---|---|
| 0 | Orientation: terminal, VS Code, permission modes |
| 1 | The core loop: plan, prompt, verify |
| 2 | Context and cost on the Pro plan |
| 3 | Make it yours: CLAUDE.md and personal files |
| 4 | Skills |
| 5 | Workflows: superpowers and Matt Pocock's skills |
| 6 | Subagents and delegation |
| 7 | Git and GitHub |
| 8 | Build your own research skill with NotebookLM |
| 9 | Connections: Chrome, MCP, hooks |
| 10 | Capstone: automate a task from your week |

Each module takes about 20 minutes and ends with optional "Level up" extras. The lessons are also in [`course/`](course/) if you want to read them directly. Reference guides are in [`guides/`](guides/).

Some ideas in the course come from Dan Martell's videos on Claude, and each one is credited in the module where it appears.

## Something broke?

Run `/kit-check` and read the failures. Each failed check includes a suggested fix. If you're still stuck, open an issue on this repo and paste in the `/kit-check` output.
