# Module 01: The Core Loop

**Time:** about 20 minutes. **You will learn:** the plan, spec, verify, small-step loop that makes Claude's output reliable.

## Why it matters

Most bad results from Claude come from a vague ask and no way to check the answer. Claude fills gaps with guesses, then builds confidently on those guesses. The fix is a repeatable loop: agree a plan before anything changes, describe what "done" looks like, give Claude a way to check its own work, and move in small steps you can review. This works the same for code and for knowledge work (a report, an email, a research summary).

## The lesson

### 1. Plan mode, every time

Dan Martell, in "1000+ hours of Learning Claude in 15 Minutes (Beginner to Pro)", says he uses plan mode 100% of the time. Treat that as his habit, not a rule from Anthropic, but it is a good default.

In plan mode Claude reads and thinks but changes nothing. Enter it with Shift+Tab or:

```text
/plan
```

Read the plan. Push back on anything wrong. Only when it matches what you want, switch to auto mode (Shift+Tab) and let it execute. Correcting a plan costs one message; correcting a finished build costs many.

### 2. Spec first

Before asking for the thing, write down what the thing is. A spec can be five lines:

```text
Goal: a PowerShell script that renames photos by date taken.
Input: a folder path.
Output: files renamed YYYY-MM-DD_HHMMSS.jpg, no overwrites.
Constraints: no external modules, dry-run flag by default.
Done when: running it twice changes nothing the second time.
```

For knowledge work, the spec is audience, purpose, length and the decision the document must support.

### 3. Reverse prompting and 1-3-1

You do not have to write the spec alone. Ask Claude to interview you:

```text
I want to build X. Before planning, ask me questions one at a time
until you are confident you understand what done looks like.
```

Martell calls this reverse prompting (in "The AI Cheat Codes Every Founder Needs in 2026"). It pairs with his 1-3-1 framework: bring one problem, three options, one recommendation. Applied to Claude:

```text
Here is the problem: ... Give me three options with trade-offs,
then your one recommendation and why.
```

You stay the decision maker; Claude does the legwork.

### 4. The 4-part prompt

Martell's structure from "The AI Cheat Codes Every Founder Needs in 2026" is Role, Context, Command, Format:

```text
Role:    You are a senior Python reviewer.
Context: This is a hobby CLI; readability beats cleverness.
         The file is @src/cli.py.
Command: Review it for bugs and unclear naming.
Format:  A numbered list, most serious first, max 10 items.
```

You will not write all four parts for a one-line fix. Use it when the output matters.

### 5. Give Claude a way to verify

Claude is far better when it can check its own work. Give it something concrete to check against:

- **Code:** tests. "Write a failing test first, then make it pass, then run the full suite."
- **Scripts:** a command to run and the expected output.
- **Writing:** a rubric. "Score your draft against these five criteria and revise anything below 4/5."

Then ask it to show you the evidence (test output, rubric scores), not just say it is done.

### 6. Small steps

Big asks produce big diffs you cannot review. Break the plan into steps, have Claude do one, check it, commit, then do the next:

```text
Do step 1 only. Stop and show me the diff and test output.
```

Commit after each good step (Module 00). If step 3 goes wrong, you lose step 3, not the whole job.

## Exercise

1. Create the sandbox:
   ```powershell
   mkdir $HOME\claude-learn\01-core-loop
   cd $HOME\claude-learn\01-core-loop
   git init
   claude
   ```
2. In plan mode, reverse prompt: "I want a small Python or PowerShell tool that counts words in every .txt file in a folder. Ask me questions one at a time until the spec is clear." Answer its questions.
3. Ask Claude to write the agreed spec to `SPEC.md`. (Switch to auto mode for this step.) Commit.
4. Back in plan mode, ask for a step-by-step plan that includes tests. Review it and request at least one change.
5. Switch to auto mode and say: "Do step 1 only, including its test, then stop." Check the diff and test output. Commit.
6. Repeat for the remaining steps, committing after each.
7. Finally, use a 4-part prompt (Role, Context, Command, Format) to ask for a review of the finished tool. Save the review to `REVIEW.md`.

## Check

- `SPEC.md` exists and states a "done when" condition.
- At least one test file exists and the tests pass when run.
- `git log --oneline` shows at least three commits (spec, at least one step, review).
- `REVIEW.md` exists and is a numbered list.
- Learner can explain the difference between plan mode and auto mode in one sentence.
- Learner can say what 1-3-1 stands for and who it is attributed to.

## Level up (optional)

- Repeat the loop for a non-code task: a one-page briefing note, with a five-point rubric Claude must score itself against.
- Ask Claude to deliberately break one test, then fix it, and watch how it uses the test output.
- Try voice dictation for your reverse-prompting answers (Martell argues dictation is faster than typing).

## Sources

- Best practices: https://code.claude.com/docs/en/best-practices
- Common workflows: https://code.claude.com/docs/en/common-workflows
- Permission modes (plan mode): https://code.claude.com/docs/en/permission-modes
- Dan Martell, "1000+ hours of Learning Claude in 15 Minutes (Beginner to Pro)": https://www.youtube.com/watch?v=sL5hPovH1vU
- Dan Martell, "The AI Cheat Codes Every Founder Needs in 2026" (cited by title)
