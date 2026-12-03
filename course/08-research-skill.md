# Module 08: Build Your Own Research Skill

**Time:** about 20 minutes (plus setup if NotebookLM is new to you). **You will learn:** to build a skill that researches a topic with NotebookLM and writes a cited brief.

## Why it matters

Ask Claude to "research X" and it will search the web and read pages straight into your context. Ten long pages can eat a large slice of your context window and your usage, and the reading happens once and is gone.

A better pattern: let Google's NotebookLM do the reading. You load sources into a notebook, then ask questions. NotebookLM answers from those sources, with citations. Claude only sees the short answers, never the full source text. That is cheaper, more grounded, and the notebook stays around for follow-up questions.

You will package this as a skill so that "research X" always follows the same disciplined steps. This is the Rule of R from Module 06 in action: research is repetitive, rules-based and has a clear return.

## The lesson

### Prerequisite

You need the `notebooklm` command line tool installed and signed in. If you have not done this, follow `guides/notebooklm.md` first. Quick test:

```powershell
notebooklm list
```

If that lists notebooks (or an empty list) without an error, you are ready. If you get an auth error, run `notebooklm login` again.

### The seven-step pattern

1. **Scope.** Clarify the question before searching. Break it into three to six sub-questions. Ask the user about anything ambiguous: time range, audience, depth.
2. **Discover.** Use web search to find 10 to 50 quality sources. Rank by trust: official documentation first, then papers and standards, then reputable creators. YouTube URLs are allowed; NotebookLM can read their transcripts. Drop thin or duplicate pages.
3. **Ingest.** Create a notebook named `<topic> - <date>`, then add each source:
   ```powershell
   notebooklm create "<topic> - <date>" --use
   notebooklm source add <url>
   ```
   `--use` makes the new notebook the active one; without it, `source add` and `ask` go to whichever notebook was active before. `notebooklm use <id>` switches later, and `-n <id>` targets one notebook for a single command. Check `notebooklm --help` and `notebooklm source --help` for the rest. Do not guess flags.
4. **Ask.** Put each sub-question to the notebook with `notebooklm ask`. The answers are grounded in the sources and cited. Source text stays out of Claude's context, which is what makes this token-efficient.
5. **Write the brief.** Save a cited brief to `research/<topic>-<date>.md` with: the question, key findings (each with its source), a source list, and gaps (what the sources did not answer). Never invent a source. If something is not in the notebook, say so.
6. **Reuse.** Before creating a notebook, run `notebooklm list`. If a notebook on this topic already exists, ask it first and only add new sources if there is a gap.
7. **Recover.** On any auth or CSRF error, re-run `notebooklm login`, then retry. Do not trust a status check alone; test with `notebooklm list`.

### Skill or agent?

You can build this either way:

- **Skill** (`~/.claude/skills/research/SKILL.md`): instructions that load into your current session when triggered. Good when you want to watch and steer.
- **Agent** (`~/.claude/agents/research.md`, see Module 06): runs in its own context and hands back a summary. Good when the search results themselves are noisy and you only want the brief.

Start with a skill. Convert it to an agent later if it clutters your context.

### Starter SKILL.md

Copy this skeleton and make it yours. The `description` is what Claude reads to decide when to load the skill, so list the phrases you actually say.

```markdown
---
name: research
description: Research a topic using NotebookLM and write a cited brief. Use when the user says "research", "look into", "find sources on", "what does the evidence say about", "compare options for", or asks a question that needs many sources.
---

# Research

Goal: a cited brief at `research/<topic>-<date>.md`. Done means every finding cites a source in the notebook, and gaps are listed.

## Steps

1. Scope: restate the question. Write 3 to 6 sub-questions. Ask the user about anything ambiguous before searching.
2. Reuse: run `notebooklm list`. If a matching notebook exists, run `notebooklm use <id>` and skip to step 5.
3. Discover: web search for 10 to 50 sources. Rank: official docs > papers and standards > reputable creators. YouTube URLs allowed. Show the user the list before ingesting.
4. Ingest: `notebooklm create "<topic> - <date>" --use`, then `notebooklm source add <url>` for each source. Check `notebooklm --help` for exact usage. Note any source that fails to add.
5. Ask: one `notebooklm ask` per sub-question. Do not read the full sources yourself.
6. Write: `research/<topic>-<date>.md` with sections Question, Key findings (cited), Sources, Gaps.
7. Report: tell the user the file path and the top three findings.

## Rules

- Never invent a source, quote, figure or URL.
- If NotebookLM gives an auth or CSRF error, run `notebooklm login` and retry once. If it still fails, stop and tell the user.
- Keep source text out of this conversation. Ask the notebook, do not paste pages.
```

## Exercise

1. Set up the sandbox:
   ```powershell
   New-Item -ItemType Directory -Force "$HOME\claude-learn\08-research-skill\research"
   New-Item -ItemType Directory -Force "$HOME\.claude\skills\research"
   ```
2. Confirm NotebookLM works: `notebooklm list`. Then read the real help so your skill uses correct syntax:
   ```powershell
   notebooklm --help
   notebooklm source --help
   notebooklm ask --help
   ```
   Note how to point `source add` and `ask` at a specific notebook.
3. Create `$HOME\.claude\skills\research\SKILL.md` from the skeleton. Edit step 4 and step 5 so they match what the help output told you. Add two or three trigger phrases you personally use.
4. Start Claude in the sandbox:
   ```powershell
   Set-Location "$HOME\claude-learn\08-research-skill"
   claude
   ```
5. Pick a small topic you genuinely want to know about. Keep it narrow, for example "best practices for writing git commit messages". Say: "Research best practices for writing git commit messages. Keep it to about 10 sources."
6. Watch which steps it follows. Approve the source list before ingestion.
7. Open the brief in `research\`. Pick two findings and check the cited source really says that.
8. Run `notebooklm list` and confirm the notebook exists. Ask one follow-up question of the same notebook through Claude to test reuse.

## Check

- `$HOME\.claude\skills\research\SKILL.md` exists with `name` and `description` frontmatter, and the description contains trigger phrases.
- The skill's steps include scope, reuse check, discover, ingest, ask, write and auth recovery.
- The skill uses only `notebooklm` commands the learner confirmed in `--help` output.
- A brief exists at `$HOME\claude-learn\08-research-skill\research\<topic>-<date>.md` with Key findings, Sources and Gaps sections.
- Every finding in the brief cites a source; the learner spot-checked two.
- `notebooklm list` shows the new notebook.

## Level up (optional)

- Convert the skill into an agent at `~/.claude/agents/research.md` with a narrow `tools` list. Compare how much of your main context each version uses (`/context`).
- Add a rule that the brief must flag where sources disagree, and name both sides.
- Add a step that asks NotebookLM "what is missing from these sources?" and feeds the answer into the Gaps section.

## Sources

- Claude Code documentation, code.claude.com: skills and subagents.
- `notebooklm-py` command line help (`notebooklm --help`), installed per `guides/notebooklm.md`.
- NotebookLM web app, notebooklm.google.com.
