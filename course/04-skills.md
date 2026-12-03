# Module 04: Skills

**Time:** about 20 minutes. **You will learn:** how to turn a task you repeat into a skill Claude runs on demand.

## Why it matters

If you keep typing the same long instructions ("review this the way I like", "write the weekly update in my format"), you are paying for them in time and context every time. A skill packages those instructions once. Claude knows the skill exists, loads the full instructions only when it is needed, and you can call it by name.

## The lesson

### What a skill is

A skill is a folder containing a `SKILL.md` file. The file starts with frontmatter (a short block between `---` lines), then the instructions:

```markdown
---
name: weekly-update
description: Write my weekly status update. Use when I ask for a weekly update, status report or end-of-week summary.
---

1. Ask me for this week's wins, blockers and next steps if I have not given them.
2. Write three short sections: Done, Blocked, Next.
3. Maximum 150 words. Plain English, no jargon.
```

Where skills live:

| Path | Available in |
|---|---|
| `~/.claude/skills/<name>/SKILL.md` | All your projects on this machine |
| `.claude/skills/<name>/SKILL.md` | This repository only |

### How it loads

By default only the **description** sits in context. The full skill body loads when the skill is invoked, either by you typing `/weekly-update` or by Claude deciding the description matches what you asked. So:

- The **description** decides when it fires. Say what it does and the phrases that should trigger it.
- The **body** should be concise. Once loaded it stays in context for the rest of the conversation.

### When to make one

Dan Martell's rule of thumb, from "1000+ hours of Learning Claude in 15 Minutes (Beginner to Pro)": if you do something more than three times a week, make it a skill. In "You're Not Behind (Yet): How to Build Your First AI Agent" he adds a filter he calls the Rule of R: good candidates are Repetitive, Rules-based, and give a Return on the effort.

Good first skills for a coder doing knowledge work too: commit message style, code review checklist, meeting notes to actions, weekly update, an "explain this to a non-technical reader" rewrite.

### The Camcorder Method

Martell's Camcorder Method: do the task once while it is recorded or watched, then turn the recording into a playbook. With Claude, the conversation is the recording:

1. Do the task once with Claude, step by step, correcting it as you go.
2. When the result is right, say:

```text
Turn what we just did into a skill called <name>. Include the steps,
the corrections I made, and a description that says when to use it.
Save it to ~/.claude/skills/<name>/SKILL.md.
```

3. Read the file it writes. Trim anything that only applied to that one run.

### Chain small skills

Martell recommends small skills that feed each other rather than one giant one. His example is a voice skill that feeds an email skill. Small skills are easier to test, reuse and fix. A skill can simply say "Use the voice skill for tone" to pull another in.

### Test it

A skill is not done until it fires when it should and produces what you expect:

1. Start a fresh session (`/clear`) so the test is clean.
2. Call it directly: `/<name>`.
3. Then ask for the task in plain words without naming it, and see if Claude picks it up. If not, improve the description.
4. Check the output against what you would have written yourself.

## Exercise

1. Create the sandbox:
   ```powershell
   mkdir $HOME\claude-learn\04-skills
   cd $HOME\claude-learn\04-skills
   claude
   ```
2. Pick a small task you genuinely repeat (for example, turning rough notes into a tidy summary). Paste in some rough notes (non-confidential) and work with Claude until the summary is how you want it. Correct it at least once.
3. Use the Camcorder prompt above to turn it into a skill. Choose a short lowercase name with hyphens, such as `tidy-notes`.
4. Open `$HOME\.claude\skills\<name>\SKILL.md` and read it. Edit the description so it lists two or three trigger phrases.
5. Run `/clear`. Invoke the skill by name on a new set of notes. Save the output to `test-1.md` in the sandbox.
6. Run `/clear` again. Ask for the task in plain words without naming the skill. Save the output to `test-2.md`.
7. If test 2 did not use the skill, improve the description and repeat step 6.

## Check

- `$HOME\.claude\skills\<name>\SKILL.md` exists, has frontmatter with `name` and `description`, and the description includes trigger phrases.
- `test-1.md` and `test-2.md` exist in the sandbox and follow the skill's format.
- The skill body is under about 50 lines.
- Learner can explain in one sentence why only the description is loaded until the skill is used.
- Learner can describe the Camcorder Method in one sentence and attribute it to Martell.

## Level up (optional)

- Split your skill into two smaller ones that chain (for example `voice` and `tidy-notes`, where the second uses the first).
- Move a long block from your CLAUDE.md into a skill and measure the change with `/context`.
- Make a project-only skill under `.claude/skills/` in a real repo.

## Sources

- Skills: https://code.claude.com/docs/en/skills
- Dan Martell, "1000+ hours of Learning Claude in 15 Minutes (Beginner to Pro)": https://www.youtube.com/watch?v=sL5hPovH1vU
- Dan Martell, "You're Not Behind (Yet): How to Build Your First AI Agent" (cited by title)
