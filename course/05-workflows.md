# Module 05: Workflows

**Time:** about 20 minutes. **You will learn:** how to use the superpowers and mattpocock-skills plugins, and when to reach for each.

## Why it matters

You now know the core loop (Module 01) and how skills work (Module 04). Two plugins installed by this kit package that loop into ready-made skills written by experienced engineers: brainstorm before building, plan before coding, test first, debug methodically. You get a disciplined workflow without writing it yourself.

## The lesson

### Check they are installed

```powershell
claude plugin list
```

If either is missing:

```powershell
claude plugin marketplace add anthropics/claude-plugins-official
claude plugin install superpowers@claude-plugins-official
claude plugin install mattpocock-skills@claude-plugins-official
```

### Heads up: they change how sessions behave

These plugins are not passive. superpowers in particular adds instructions at session start that push Claude to look for a relevant skill before acting. Expect Claude to stop and brainstorm, ask questions, or insist on a failing test before writing code. That is the point, but it means:

- Sessions feel slower at the start and faster at the end.
- For a one-line fix, just say so: "small change, skip brainstorming".
- If behaviour surprises you, ask Claude which skill it is following.

### superpowers

The main skills, in the order you meet them on a feature:

| Skill | What it does |
|---|---|
| `brainstorming` | Before building anything new, explores what you actually want, one question at a time, and writes a design |
| `writing-plans` | Turns the design or spec into a step-by-step implementation plan |
| `test-driven-development` | Write a failing test, make it pass, refactor |
| `systematic-debugging` | Find the root cause before proposing any fix |
| `using-git-worktrees` | Works in a separate git worktree so your main checkout stays clean |

Usually they trigger on their own from the description. You can also ask directly: "Use the brainstorming skill on this idea." Brainstorming is not just for code; it works for a talk, a report outline or a plan.

### mattpocock-skills

A second set with a slightly different style. Run this once in each repo you use them in:

```text
/setup-matt-pocock-skills
```

Key skills:

| Skill | What it does |
|---|---|
| `grilling` | Questions you hard on a plan or decision to find weak spots |
| `tdd` | Test-first development with a red, green, refactor loop |
| `diagnosing-bugs` | A diagnosis loop for hard bugs and performance regressions |
| `codebase-design` | Shared vocabulary for designing modules, seams and interfaces |

### When to use which

| Situation | Reach for |
|---|---|
| New feature, idea still fuzzy | superpowers `brainstorming`, then `writing-plans` |
| You have a plan and want it attacked | mattpocock `grilling` |
| Building or fixing with tests | either `test-driven-development` or `tdd`; pick one and stay consistent |
| Bug you cannot explain | superpowers `systematic-debugging`; for slow or flaky issues, mattpocock `diagnosing-bugs` |
| Code getting tangled, unclear where things belong | mattpocock `codebase-design` |
| Risky change you want isolated | superpowers `using-git-worktrees` |
| Non-code decision (job offer, purchase, plan) | `brainstorming` to explore, `grilling` to stress-test |

All of these sit on top of the core loop: plan mode, a spec, a way to verify, small steps, commits.

## Exercise

1. Create the sandbox repo:
   ```powershell
   mkdir $HOME\claude-learn\05-workflows
   cd $HOME\claude-learn\05-workflows
   git init
   "# workflows sandbox" | Out-File -Encoding utf8 README.md
   git add -A; git commit -m "checkpoint"
   claude
   ```
2. Run `/setup-matt-pocock-skills` and accept its defaults.
3. Say: "I want a tiny command-line tool that converts temperatures between Celsius and Fahrenheit. Use the brainstorming skill." Answer its questions until it writes a design.
4. Ask it to use the writing-plans skill to turn the design into a plan. Save it as `PLAN.md` if it has not already.
5. Say: "Grill me on this plan." Answer at least three questions and update `PLAN.md` if anything changes.
6. Build the first step with TDD: "Use test-driven-development for step 1." Confirm a failing test appears before the implementation. Commit.
7. Introduce a bug yourself (for example, swap a `+` for `-`), then say: "A test is failing. Use systematic-debugging." Let it find the cause. Commit the fix.

## Check

- `claude plugin list` shows both superpowers and mattpocock-skills.
- A design document and `PLAN.md` exist in the sandbox.
- A test file exists and the tests pass.
- `git log --oneline` shows a commit where a test was added before or with the first implementation, and a later fix commit.
- Learner can name which skill to use for a fuzzy new idea and which for an unexplained bug.
- Learner can explain in one sentence how these plugins change normal session behaviour.

## Level up (optional)

- Run a whole small feature inside a git worktree using `using-git-worktrees`, then merge it back.
- Use `grilling` on a non-code decision you are actually facing.
- Ask `codebase-design` to review the structure of one of your real projects and suggest one improvement.

## Sources

- Plugins: https://code.claude.com/docs/en/plugins/overview
- Discover and install plugins: https://code.claude.com/docs/en/plugins/install
- Skills: https://code.claude.com/docs/en/skills
- Common workflows: https://code.claude.com/docs/en/common-workflows
