# Module 06: Subagents

**Time:** about 20 minutes. **You will learn:** when to hand work to a subagent, and how to build your own.

## Why it matters

Everything Claude reads lands in your context window. A broad search across a codebase, a long log file or a pile of web pages can fill it with text you only needed once. A subagent is a separate Claude instance with its own fresh context. It does the noisy work, then hands back a short report. Your main conversation stays clean and focused.

Subagents are also how you move from "Claude helps me" to "Claude runs a small team for me". That shift is the theme of the second half of this course.

## The lesson

### What a subagent is

When Claude delegates, it starts a helper with:

- its own context window (it does not see your conversation unless told)
- a task description written by the main Claude
- a set of tools it is allowed to use
- optionally, a different model

The helper works, then returns one message. Only that message enters your main context.

### When they save context, and when they cost more

Subagents save context when the work is noisy: searching many files, reading long documents, running a test suite with verbose output. You get the conclusion without the clutter.

They cost more when the task is tiny. Each subagent starts cold and has to rebuild its understanding, so a two-line fix delegated to a subagent burns more of your usage than doing it inline. Rule of thumb:

| Situation | Do it |
|---|---|
| "Find every place we call the payments API" across a big repo | Subagent |
| "Read these five long PDFs and summarise" | Subagent |
| "Rename this variable in one file" | Inline |
| Next step needs judgement from the whole conversation | Inline |

### Custom agents

You can define your own specialists as markdown files. Personal agents live in `~/.claude/agents/<name>.md` (on Windows, `C:\Users\<you>\.claude\agents\`). A project can also have its own in `.claude/agents/`.

Each file has YAML frontmatter, then a system prompt:

```markdown
---
name: reviewer
description: Reviews a diff or file for bugs, unclear naming and missing tests. Use after writing code or when asked to "review this".
tools: Read, Grep, Glob
model: sonnet
---

You are a careful code reviewer. ...
```

- `name`: how you and Claude refer to it.
- `description`: when to use it. Claude reads this to decide whether to delegate, so write it like a trigger: what it does and the phrases that should invoke it.
- `tools`: the tools it may use. Leave out write tools for a read-only reviewer.
- `model`: for example `sonnet`, `haiku` or `opus`. A cheap model suits narrow, well-defined jobs.

You can ask for it directly ("use the reviewer agent on my last change") or let Claude pick it from the description.

### Orchestrator and specialists

Dan Martell, in "1000+ hours of Learning Claude in 15 Minutes (Beginner to Pro)", describes an orchestrator agent that directs specialist sub-agents, moving you from "human in the loop" to "human on the loop". The short version: one agent, one lane. A reviewer reviews. A researcher researches. Nobody does everything.

### The AGENT framework

In "You're Not Behind (Yet): How to Build Your First AI Agent", Martell gives a five-step checklist. Use it every time you write an agent file:

- **Aim**: write a one-sentence definition of done. "Returns a list of bugs with file and line, ranked by severity."
- **Give identity**: who is this agent? A role and a tone, in the system prompt.
- **Equip**: context, playbooks, memory and tools. In Claude Code that means the system prompt, any files it should read and the `tools` line.
- **Narrow scope**: one agent per job. No mega agent.
- **Trust in stages**: start by reviewing every output. Loosen only as it earns trust.

### The Rule of R

Same video. An agent is worth building when the work is:

- **Repetitive**: you do it often.
- **Rules-based**: you could write down how to do it.
- **Return**: the time saved beats the time to build.

If a task fails any of the three, keep doing it in conversation.

## Exercise

Build a small read-only reviewer agent and run it on some deliberately flawed code.

1. Create the sandbox and open Claude there:
   ```powershell
   New-Item -ItemType Directory -Force "$HOME\claude-learn\06-subagents"
   Set-Location "$HOME\claude-learn\06-subagents"
   claude
   ```
2. Ask Claude: "Write a short Python file `cart.py` with a function that totals a shopping cart. Include two subtle bugs and one badly named variable. Do not tell me what they are."
3. Exit Claude (`/exit`). Create the agents folder if it does not exist:
   ```powershell
   New-Item -ItemType Directory -Force "$HOME\.claude\agents"
   ```
4. Create `$HOME\.claude\agents\reviewer.md`. Use the frontmatter above and write the body yourself using AGENT:
   - Aim: one sentence stating what "done" looks like.
   - Identity: one or two lines on role and tone.
   - Narrow scope: say it must not edit files, only report.
   - Output format: a table of file, line, severity, problem, suggested fix.
5. Restart `claude` in the sandbox and run: "Use the reviewer agent to review cart.py."
6. Compare its findings with what Claude planted. Ask: "What were the planted bugs? Did the reviewer find them all?"
7. Tighten the agent's prompt if it missed anything, then run it once more.

## Check

- `$HOME\.claude\agents\reviewer.md` exists with `name`, `description`, `tools` and `model` in its frontmatter.
- The `tools` line contains no write or edit tools.
- The body has a one-sentence definition of done (Aim) and a stated output format.
- `$HOME\claude-learn\06-subagents\cart.py` exists and has not been modified by the reviewer.
- The learner can say, in their own words, one case where a subagent saves context and one where it costs more.
- The learner can name the three parts of the Rule of R.

## Level up (optional)

- Build a second specialist, for example a `test-writer` that is allowed to edit only test files. Then ask Claude to review a change with `reviewer` and fill gaps with `test-writer`. You are now the orchestrator's manager.
- Set the reviewer's `model` to `haiku` and compare quality against `sonnet` on the same file. Decide which is good enough.

## Sources

- Claude Code documentation, code.claude.com: subagents and context management.
- Dan Martell, "1000+ hours of Learning Claude in 15 Minutes (Beginner to Pro)", https://www.youtube.com/watch?v=sL5hPovH1vU (orchestrator and specialist sub-agents, human on the loop).
- Dan Martell, "You're Not Behind (Yet): How to Build Your First AI Agent" (AGENT framework, Rule of R).
