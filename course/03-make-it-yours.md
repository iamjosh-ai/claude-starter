# Module 03: Make It Yours

**Time:** about 20 minutes. **You will learn:** how to give Claude lasting knowledge of you, your projects and your voice.

## Why it matters

Every new session starts with no memory of you. Without help, you re-explain your stack, your preferences and your writing style every time. CLAUDE.md files and a small set of personal files fix that: written once, loaded automatically, kept short so they do not eat your context.

## The lesson

### CLAUDE.md: where it lives

CLAUDE.md is a plain markdown file Claude reads at the start of every session. There are three common locations:

| File | Scope |
|---|---|
| `~/.claude/CLAUDE.md` | You, in every project |
| `./CLAUDE.md` (project root) | This project, shared via git |
| `./CLAUDE.local.md` | This project, just you (gitignored) |

Generate a starting project file with:

```text
/init
```

See which memory files are loaded with:

```text
/memory
```

### Keep it short: the router pattern

Keep each CLAUDE.md under 200 lines. It loads on every turn, so every line costs context. Put rules there, not essays.

The router pattern keeps it lean: CLAUDE.md holds short rules plus pointers to detail files. Pull a file in with an `@` import:

```markdown
# Global

- Be concise. Flag assumptions.
- Ask before installing anything.

@~/.claude/soul.md
@~/.claude/user.md
```

Imports can chain, up to 4 hops deep. For material Claude only needs sometimes, write the path in plain text instead ("For release steps, read `docs/release.md`"), so it is read only when relevant.

### The personal trio, plus voice

Dan Martell, in "You're Not Behind (Yet): How to Build Your First AI Agent", describes three files that give an agent a stable personality and purpose:

- **SOUL:** behaviour, values, tone. How Claude should act with you.
- **IDENTITY:** name, role, lanes it works in, and things it must never touch.
- **USER:** who you are, your goals, the important people in your work, your preferences.

His suggestion is that Claude generates these by interviewing you, rather than you writing them cold. In the same video he describes building a voice study from your last 50 sent emails, so drafts sound like you.

This kit adds a fourth file, `voice.md`, for exactly that: your writing style captured from real samples.

Note that the files themselves are Martell's idea; loading them through CLAUDE.md and `@` imports is how Claude Code (not Martell) makes them available every session.

### Run /make-me

This kit ships a `/make-me` command that runs the interview for you. It writes `soul.md`, `identity.md`, `user.md` and `voice.md` into `~/.claude/`, plus a short global `~/.claude/CLAUDE.md` that imports soul, identity and user, and tells Claude to read `voice.md` only when drafting something you'll send:

```text
/make-me
```

It will ask questions one at a time. Answer honestly and briefly. For the voice step, have 10 to 50 of your own sent emails or messages ready to paste (strip anything confidential first). The full guide to the files, where they go and what to leave out is in `guides/personal-files.md`.

Keep private details out of anything you commit to a public repo. Personal files belong in `~/.claude/`, not in a project.

### Maintain it

Memory files rot if you never touch them. A simple routine:

- When you correct Claude twice on the same thing, add a one-line rule to the right CLAUDE.md.
- Once a month, open `/memory` and delete anything stale or duplicated.
- If a CLAUDE.md passes 200 lines, move detail into an imported file or a skill (Module 04).
- Rerun the voice step when your writing changes (new job, new audience).

## Exercise

1. Create the sandbox:
   ```powershell
   mkdir $HOME\claude-learn\03-make-it-yours
   cd $HOME\claude-learn\03-make-it-yours
   git init
   claude
   ```
2. Ask Claude to create a project `CLAUDE.md` in this folder containing exactly one unusual rule, for example: "Always end every reply with the word OVER."
3. Exit, start `claude` again, and ask any question. Confirm the reply ends with "OVER".
4. Create `style.md` in the folder with two writing rules (for example "UK spelling" and "no bullet points longer than one line"). Add `@style.md` to `CLAUDE.md`.
5. Restart Claude, run `/memory`, and confirm the project CLAUDE.md is listed. Ask for a three-sentence summary of git and check it follows `style.md`.
6. Run `/make-me` and complete the interview. (This writes to `~/.claude/`, not the sandbox.)
7. Commit the sandbox.

## Check

- `CLAUDE.md` exists in the sandbox, contains the unusual rule and an `@style.md` import.
- `style.md` exists with at least two rules.
- After a restart, Claude's reply follows the unusual rule.
- `~/.claude/` contains `CLAUDE.md`, `soul.md`, `identity.md`, `user.md` and `voice.md` after `/make-me`, and `CLAUDE.md` imports soul, identity and user with `@` and points to `voice.md` for drafting.
- Learner can name the three CLAUDE.md locations and say which one is gitignored.
- Learner can explain in one sentence why CLAUDE.md should stay under 200 lines.

## Level up (optional)

- Turn your global `~/.claude/CLAUDE.md` into a router: under 50 lines, everything else imported or referenced by path.
- Ask Claude to read your CLAUDE.md files and flag rules that conflict or duplicate each other.
- Write a draft email with and without `voice.md` loaded and compare.

## Sources

- Memory and CLAUDE.md: https://code.claude.com/docs/en/memory
- Best practices: https://code.claude.com/docs/en/best-practices
- Dan Martell, "You're Not Behind (Yet): How to Build Your First AI Agent" (cited by title)
- Dan Martell, "Learn 97% of Claude in Under 16 Minutes": https://www.youtube.com/watch?v=wZeOwqmSw84
- Kit guide: `guides/personal-files.md`
