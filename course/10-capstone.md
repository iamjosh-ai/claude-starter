# Module 10: Capstone, Your First Real Automation

**Time:** about 20 minutes to plan, longer to build. **You will learn:** to find the work worth handing to Claude, and to build and ship it as a skill or agent.

## Why it matters

The modules so far gave you tools. This one is about choosing what to point them at. Most people use Claude for whatever is in front of them. The people who get the most from it look at their week, find the repeating work, and build something that does it every time.

This module borrows a set of business frameworks from Dan Martell and applies them to Claude. The framework names are his; the way they are applied here is a summary, and any figures are his claims.

## The lesson

### Buyback 92/8

Martell's Buyback idea, applied to AI: let AI do about 92% of a task, and keep the 8% only you can do. That 8% is **Taste** (knowing what good looks like), **Vision** (knowing where it is going) and **Care** (caring about the person on the other end). Do not aim to remove yourself. Aim to spend yourself only where it counts.

### DRIP matrix

Martell's DRIP matrix is a two-by-two for sorting your tasks so you can see which ones to hand off. Applied to Claude, sort each task by one question first: is this easy for a computer? Tasks that are easy for a computer and draining for you go to Claude first.

### Camcorder Method

Martell's Camcorder Method: do the task once while it is being recorded or watched, then turn the recording into a playbook. With Claude, the "camera" is the conversation. Do the task once together, step by step, correcting as you go. Then say: "Turn what we just did into a skill." The corrections you made become rules.

### Replacement Ladder

Martell's Replacement Ladder is the order in which to hand work off, from lowest to highest stakes: **admin, delivery, marketing, sales, leadership**. Start at the bottom. Admin tasks (sorting files, drafting routine replies, tidying notes) are low risk and teach you how much to trust your setup.

### Rule of R and the three-times rule

From Module 06: build only when the task is **Repetitive**, **Rules-based** and has a positive **Return**. Martell's shortcut, from "1000+ hours of Learning Claude in 15 Minutes (Beginner to Pro)": if you do something more than three times a week, make it a skill. In the same video he recommends planning first, every time, which is why the build below starts in plan mode.

### The six levels

In the same video Martell describes six levels of AI use: **Amateur, Regular, Integrator, Operator, Builder, Agent Orchestrator**. The descriptions below are this course's reading of the names, to help you self-assess, not his definitions:

| Level | You probably... |
|---|---|
| Amateur | Ask the occasional question, copy the answer out. |
| Regular | Use Claude daily, but start from scratch each time. |
| Integrator | Have it wired into your work: projects, memory files, a `CLAUDE.md`. |
| Operator | Drive Claude Code confidently: plan mode, permissions, git, context hygiene. |
| Builder | Turn repeated work into skills and agents. |
| Agent Orchestrator | Run specialists under an orchestrator and review outcomes rather than steps. |

Finishing this course with the exercise below done puts you at Builder.

## Exercise

1. Create the sandbox and an audit file:
   ```powershell
   New-Item -ItemType Directory -Force "$HOME\claude-learn\10-capstone"
   Set-Location "$HOME\claude-learn\10-capstone"
   claude
   ```
2. **Audit a week.** Ask Claude: "Interview me about my last working week, one day at a time. List every task I did, how often, and how long. Save it as `week-audit.md`." Answer honestly. Include knowledge work, not only code.
3. **Sort it.** Ask Claude to add three columns to the audit: easy for a computer (yes or no), Rule of R score (Repetitive, Rules-based, Return: yes or no each), and Replacement Ladder rung. Then: "Recommend one task, the lowest rung that scores yes on all three R's. Give me one recommendation, not a list."
4. **Find your 8%.** For the chosen task, write in `week-audit.md` which parts are Taste, Vision or Care. Those stay with you; the skill must hand them back to you for review.
5. **Camcorder it.** Do the task once with Claude in this session, on a real example. Correct it as you go.
6. **Plan.** Switch to plan mode (Shift+Tab, or `/plan`) and say: "Plan a skill (or agent, if the work is noisy) that does what we just did. Include the corrections I made as rules, and stop for my review at the 8% points." Read the plan. Push back on anything vague. Approve it.
7. **Build.** Let Claude create it in `~/.claude/skills/<name>/SKILL.md` or `~/.claude/agents/<name>.md`. Check the description has the trigger phrases you actually use. Commit a checkpoint first if it touches a git repo.
8. **Run.** Start a fresh session (`/clear`) and trigger it on a second real example.
9. **Review.** Score the output: what did it get right, what did you change? Add each fix to the skill. Trust in stages: keep reviewing every run until it stops needing fixes.
10. **Self-assess.** Add a line to `week-audit.md`: which of the six levels you are at today, and what you will do next to reach the one above.

## Check

- `$HOME\claude-learn\10-capstone\week-audit.md` exists with a task list, the sort columns and one chosen task.
- The chosen task scores yes on Repetitive, Rules-based and Return.
- The 8% (Taste, Vision, Care) for the task is written down.
- A plan was approved in plan mode before building (the learner can describe one change they made to it).
- A new `SKILL.md` or agent file exists with a clear `description` and at least one rule from the learner's corrections.
- The skill or agent was run on a second real example in a fresh session.
- `week-audit.md` ends with a self-assessed level and a next step.

## Level up (optional)

- Chain skills. Martell's example in "1000+ hours of Learning Claude in 15 Minutes (Beginner to Pro)" is a voice skill feeding an email skill. If you built `voice.md` (see `guides/personal-files.md`), make your new skill read it.
- Pick the next task on the audit and repeat. After three, build an orchestrator agent that knows when to call each one.
- Add a `Stop` or `SessionStart` hook (Module 09) that reminds you to review the skill's output.

## Sources

- Dan Martell, "1000+ hours of Learning Claude in 15 Minutes (Beginner to Pro)", https://www.youtube.com/watch?v=sL5hPovH1vU (plan mode every time, more than three times a week becomes a skill, chaining skills, six levels).
- Dan Martell, "You're Not Behind (Yet): How to Build Your First AI Agent" (Rule of R, Trust in stages).
- Dan Martell's frameworks as applied to AI: Buyback 92/8, DRIP matrix, Camcorder Method, Replacement Ladder. Wording here is a summary; check against his material before quoting.
- Claude Code documentation, code.claude.com: plan mode, skills, subagents.
