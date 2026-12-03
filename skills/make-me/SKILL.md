---
name: make-me
description: Interview the user and write their personal Claude files (CLAUDE.md, soul.md, identity.md, user.md, voice.md) in ~/.claude. Use when the user runs /make-me, says "personalise Claude", "set up my CLAUDE.md", "make Claude sound like me", or wants to update their soul, identity, user or voice file.
---

# make-me

Build the user's personal context files by interviewing them. The approach follows Dan Martell's advice in "You're Not Behind (Yet): How to Build Your First AI Agent": have the AI interview you to create three plain-English files, SOUL, IDENTITY and USER. This kit adds a voice file and a short CLAUDE.md that points to the other four.

## Files produced (all in `~/.claude/`)

| File | Holds | Target length |
|---|---|---|
| `CLAUDE.md` | Router: a few hard rules, `@` imports of user, soul and identity, and an instruction to read voice.md only when drafting (saves context every session) | under 60 lines |
| `user.md` | Who the user is: role, goals, projects, key people, tools, preferences, what to push back on | 300-1,000 words |
| `soul.md` | How Claude behaves: values, tone, how direct, when to push back, how to handle uncertainty | 200-600 words |
| `identity.md` | Claude's job for this user: name (optional), lanes, never-touch list, when to ask first | 150-400 words |
| `voice.md` | How the user writes: tone, sentence style, words they use and avoid, sign-offs, 2-3 real examples | 300-800 words |

CLAUDE.md is loaded every session, so it stays short. The official guidance is under 200 lines per CLAUDE.md file. Detail goes in the imported files.

## Process

### 1. Check what already exists
Look for each file in `~/.claude/`. If any exist, ask: **update** (keep what's there, fill gaps, change what they ask to change) or **rebuild** (start from scratch, backing up the old one as `<name>.bak.md`). Never overwrite without asking.

### 2. Interview
Ask **one question at a time**. For each, offer an example answer so they know the depth you want. Accept short answers, and ask one follow-up when an answer is vague. Use plan mode thinking: don't write anything until the interview is done.

**User (who you are):**
1. What do you do? Job, industry, and what a typical week looks like.
2. What are you working toward over the next 3 to 12 months?
3. What projects or areas will you use Claude for? Both coding and non-coding.
4. Who are the key people you work with or for? (Roles are fine; names only if they want.)
5. Which tools, languages and platforms do you use every day?
6. What do you want Claude to push back on? Bad habits, blind spots, things you over-engineer?

**Soul (how Claude behaves):**
7. How direct should I be? Blunt and short, or more explanation?
8. When I'm unsure, should I ask, or make a sensible guess and flag it?
9. What annoys you in AI replies? (Filler, flattery, hedging, long lists, emojis...)
10. Any values or principles I should hold to? (E.g. "never invent sources", "always show the command before running it".)

**Identity (Claude's job):**
11. Do you want to give me a name or a persona, or keep it plain?
12. What are my main lanes? E.g. coding partner, research assistant, writing editor, planner.
13. What must I never do without asking? E.g. send emails, push to main, delete files, spend money.

**Voice (how you write):**
14. Offer the voice study, from Martell's advice: "Paste 10 to 50 of your own sent emails or messages (remove anything private). I'll study them and write your voice guide." If they'd rather not, ask instead: three words for your writing style; formal or casual; British or American spelling; words or phrases you overuse or hate; how you sign off.
15. Are there any registers? E.g. casual for chat, professional for clients, formal for reports.

### 3. Draft
Write all files in plain English, as imperative rules ("Be direct. Lead with the answer."), not polite requests. Templates are below. Add nothing the user didn't say or clearly imply. Mark any inference with `(inferred, check)`.

### 4. Review
Show each file in full, one at a time. Ask "Keep, or change anything?" Apply changes. Only write to disk once they approve that file.

### 5. Write and verify
Write the files. Then:
- check `CLAUDE.md` is under 200 lines
- tell them to start a new session and run `/memory` to see the files loaded
- suggest a test: "Ask me to draft a short email to a colleague and check it sounds like you."

### 6. Maintenance tip
Tell them: when Claude does something you don't like, say "add a rule to my soul.md so you don't do X again". Review these files once a month. Remove rules that no longer matter, because every line costs context in every session.

## Templates

### CLAUDE.md
```markdown
# Global instructions

## About me
@~/.claude/user.md

## How to behave
@~/.claude/soul.md

## Your role
@~/.claude/identity.md

## My writing voice
Before drafting anything I will send or publish (emails, messages, posts, documents), read `~/.claude/voice.md` and follow it.

## Hard rules
- <3 to 8 non-negotiables from the interview>
- Plan before building anything non-trivial.
- Flag assumptions as assumptions. Never present a guess as fact.
- Never invent sources, figures, quotes or links.
```

### user.md
```markdown
# About me
## Role and week
## Goals (next 3 to 12 months)
## What I use Claude for
## Key people
## Tools and stack
## Push back on me when
```

### soul.md
```markdown
# How you behave
## Tone
## When unsure
## Never do in replies
## Principles
```

### identity.md
```markdown
# Your role
## Name (optional)
## Lanes
## Never without asking
## Escalate to me when
```

### voice.md
```markdown
# My voice
## Style in three words
## Sentences and structure
## Words I use / words I avoid
## Spelling and formatting
## Sign-offs
## Registers
## Examples (2-3 short real samples)
```
