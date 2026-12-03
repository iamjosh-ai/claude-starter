# Guide: Set Up NotebookLM

NotebookLM is a Google tool that answers questions from sources you give it, with citations. Paired with Claude it is a cheap, grounded research engine: NotebookLM reads the sources, Claude only sees the short cited answers. Module 08 builds a research skill on top of it.

There are two ways to use it: the web app, and the `notebooklm` command line tool (from the `notebooklm-py` package) which Claude can drive.

## Route 1: the web app

1. Go to notebooklm.google.com and sign in with a Google account.
2. Create a notebook.
3. Add sources: web pages, YouTube links, PDFs, Google Docs, pasted text.
4. Ask questions in the chat panel. Answers include numbered citations you can click to see the source passage.

Use the web app to get a feel for it, or for one-off research without Claude.

## Route 2: the command line (for Claude)

### Install

You need `uv` (a Python tool installer). Then, in PowerShell:

```powershell
uv tool install "notebooklm-py[browser]"
```

### Sign in

```powershell
notebooklm login
```

This opens a browser window. Sign in with your Google account and finish the login. The session is saved for later commands. The first login downloads its own Chromium browser (about 170 MB).

**If that browser fails to download or start**, log in with your installed Chrome instead:

```powershell
notebooklm login --browser chrome
```

### Test it

```powershell
notebooklm list
```

If you see your notebooks (or an empty list) with no error, it works. Use `notebooklm list` as your test, not an auth status check: a status check can report valid on a session that no longer works.

### Learn the real syntax

Read the built-in help before scripting anything. Flags change between versions, so do not rely on examples you find online:

```powershell
notebooklm --help
notebooklm source --help
notebooklm ask --help
```

### Core commands

| Command | What it does |
|---|---|
| `notebooklm login` | Sign in, or refresh an expired session |
| `notebooklm list` | List your notebooks (also the best health check) |
| `notebooklm create "<name>" --use` | Create a notebook and make it the active one |
| `notebooklm use <id>` | Switch the active notebook (ids are shown by `notebooklm list`) |
| `notebooklm source add <url>` | Add a web page or YouTube URL to the active notebook |
| `notebooklm ask "<question>"` | Ask the active notebook a question, get a cited answer |

Plain `create` does not switch the active notebook, so pass `--use` (or run `notebooklm use <id>`) before adding sources. To target a notebook without switching, most commands accept `-n <id>`; check the help output.

### A first notebook

```powershell
notebooklm create "Git commit messages - 2026-12-03" --use
notebooklm source add https://git-scm.com/docs/git-commit
notebooklm ask "What does the documentation say a commit message should contain?"
```

Add a YouTube video the same way with `notebooklm source add <youtube url>`.

## Using it from Claude

Once `notebooklm list` works in your terminal, Claude can run the same commands. Try:

> "Use the notebooklm CLI. Create a notebook called 'Python packaging - <today>', add the official packaging guide and two other high-quality sources, then ask it what the recommended project layout is. Show me the cited answer."

Why this is token-efficient: Claude never reads the full sources. It only sees the question and NotebookLM's answer. Ten long pages might fill a large part of your context window if Claude read them directly; through NotebookLM they cost a few short answers.

Tips:

- Name notebooks `<topic> - <date>` so you and Claude can find and reuse them.
- Before creating a notebook, check `notebooklm list` for an existing one on the topic.
- Ask several narrow questions rather than one broad one.
- Keep NotebookLM's citations when Claude writes up the answer. Never let Claude invent a source.

## Fixing auth expiry

Sessions expire. Symptoms: auth errors, CSRF errors, or commands that suddenly fail.

1. Run `notebooklm login` again. Usually you will not need to re-enter your password; it refreshes the saved session.
2. Test with `notebooklm list`.
3. If it still fails, upgrade the tool (`uv tool upgrade notebooklm-py`) and log in again.
4. If login complains about the browser, run `notebooklm login --browser chrome`.

Tell your research skill to do step 1 automatically on an auth error, retry once, then stop and tell you if it still fails.
