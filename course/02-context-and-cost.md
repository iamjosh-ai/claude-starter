# Module 02: Context and Cost

**Time:** about 20 minutes. **You will learn:** how to stretch your Pro plan by managing context, model and effort.

## Why it matters

On the Pro plan you do not pay per message, but you do have usage limits. Everything Claude reads (the conversation, files, tool output, CLAUDE.md, MCP tool lists) sits in its context window and is re-processed on every turn. A bloated context costs more usage and also makes Claude worse, because the instructions that matter get buried. Managing context is the single biggest lever you have on both quality and limits.

## The lesson

### Know your limits

```text
/usage
```

This shows your plan usage bars: a session (5-hour) window and a weekly window. Anthropic does not publish fixed figures for Pro, so do not rely on numbers you read online. Watch the bars instead and learn what a heavy day looks like for you.

### Three context commands

```text
/context   show what is loaded right now and how big each part is
/compact   summarise the conversation so far and carry on
/clear     wipe the conversation and start fresh
```

When to use which:

- **`/clear` when you switch to an unrelated task.** The old conversation is dead weight. Call these leftovers "topic corpses": a finished bug hunt, a pasted log, an abandoned idea, all still being re-read every turn. Clear them out.
- **`/compact` mid-task**, when the conversation is long but you still need its thread. You can steer it: `/compact keep the decisions and the open TODOs`.
- **`/context` whenever something feels slow or off.** It tells you what is eating the window.

A good habit: one task, one conversation. Write anything worth keeping to a file (a plan, a spec, notes) before you `/clear`, so the next session can read it back.

### Choose the model

```text
/model
```

Aliases you can pick: `default`, `sonnet`, `opus`, `haiku`, `opusplan`, `fable`.

- **Sonnet:** a good daily driver for most coding and writing.
- **Opus:** the strongest for hard problems (tricky design, gnarly bugs, long reasoning). It also uses your limits fastest. On Pro the default is Opus on newer versions, so switching to Sonnet for routine work is a real saving.
- **Haiku:** cheap and quick for simple jobs.
- **opusplan:** Opus does the planning, Sonnet does the execution. A strong fit with the plan-first loop from Module 01.

### Effort

```text
/effort
```

Higher effort means more thinking and more usage. Raise it for hard problems, lower it for routine edits.

### Caveman mode

The caveman plugin (installed by this kit's setup) makes Claude reply in very terse, compressed language while keeping the technical content. Shorter replies mean less output and a lighter conversation history.

```text
/caveman
```

Use it for your own working sessions. Turn it off for anything another person will read (emails, docs, commit messages, PR descriptions).

### MCP overhead

Each MCP server you connect adds its tool descriptions to the context on every message, whether you use them or not. If a command-line tool does the same job, prefer it. For example, `gh` for GitHub returns just the output you asked for. Disconnect MCP servers you rarely use and check the effect with `/context`.

### Subagents

Subagents run a job in their own separate context and hand back a summary. That keeps noisy work (big searches, long logs) out of your main conversation. They cost more for tiny tasks, so use them for large, noisy jobs only.

### Read your status line

A status line is a bar under the prompt, driven by a small script. This kit can install one. It can show the model, how full the context window is (`context_window.used_percentage`), and on Pro, how much of your 5-hour and weekly limits you have used (`rate_limits.five_hour.used_percentage`, `rate_limits.seven_day.used_percentage`; these appear after the first response). It is configured in `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "powershell -NoProfile -File C:/Users/<you>/.claude/statusline.ps1"
  }
}
```

Glance at it the way you glance at a fuel gauge. Context climbing high on a finished task means `/clear`; high mid-task means `/compact`.

## Exercise

1. Create the sandbox and start a session:
   ```powershell
   mkdir $HOME\claude-learn\02-context-and-cost
   cd $HOME\claude-learn\02-context-and-cost
   claude
   ```
2. Run `/usage` and `/context`. Note the context size in a file called `log.md` (ask Claude to create it, or do it yourself).
3. Ask Claude to explain three PowerShell cmdlets in detail. Run `/context` again and record the new size in `log.md`.
4. Run `/compact keep only a one-line summary of each cmdlet`. Run `/context` and record the size.
5. Run `/clear`, then `/context`, and record the size.
6. Run `/model`, switch to Sonnet, ask a simple question, then switch to `opusplan`.
7. Add a short paragraph to `log.md`: which model you will use for routine work, which for hard work, and why.

## Check

- `log.md` exists with at least four context readings that show growth, then reduction after `/compact` and `/clear`.
- `log.md` names a routine model and a hard-work model with a reason.
- Learner can explain the difference between `/clear` and `/compact` in one sentence.
- Learner can name the two usage windows shown by `/usage` (5-hour and weekly).
- Learner can explain why an unused MCP server still costs context.

## Level up (optional)

- Install the kit's status line and confirm it shows the context and rate-limit percentages after your first message.
- Disconnect one MCP server you rarely use and compare `/context` before and after.
- Do a full day with Sonnet as default and Opus only on demand, then compare your `/usage` bars to a normal day.

## Sources

- Managing costs: https://code.claude.com/docs/en/costs
- Model configuration: https://code.claude.com/docs/en/model-config
- Status line: https://code.claude.com/docs/en/statusline
- MCP: https://code.claude.com/docs/en/mcp
- Subagents: https://code.claude.com/docs/en/sub-agents
- Commands: https://code.claude.com/docs/en/commands
