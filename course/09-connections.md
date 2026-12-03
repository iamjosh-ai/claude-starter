# Module 09: Connections

**Time:** about 20 minutes. **You will learn:** how to connect Claude to your browser, external tools and automatic triggers, and what each costs.

## Why it matters

So far Claude has worked on files and run commands. Real work also lives in web apps, dashboards, inboxes and services. Connections let Claude reach those. They also have a price: every connection either costs context, carries risk, or both. Knowing the trade-off is what separates a tidy setup from a slow, confused one.

There are four kinds of connection in this module:

1. **Claude in Chrome**: Claude drives your real browser.
2. **MCP servers**: plug-in tool sets for services.
3. **Hooks**: commands that run automatically at set moments.
4. **Connectors**: services you link to your Claude account.

## The lesson

### Claude in Chrome

Install the "Claude in Chrome" extension from the Chrome Web Store (version 1.0.36 or later). It works in Chrome or Edge and is included in the Pro plan. It needs you signed in with `/login` (your Claude account), not an API key.

Turn it on:

- Start a session with `claude --chrome`, or
- Inside a session, run `/chrome` to check the connection and enable it by default.

Good uses:

- Testing a web app you are building: "Open localhost:3000, click through the sign-up form and read the console errors."
- Reading pages that need you to be logged in, such as an internal wiki or a dashboard.
- Repetitive form filling or data gathering from sites with no API.

Safety, because it acts in **your** browser with **your** logins:

- It can do anything you can do on a site where you are signed in. Be specific about what it may touch. Never point it at banking or admin panels casually.
- Avoid actions that pop up browser dialogs (alerts, "are you sure" confirmations, print or file dialogs). They can block the extension and stall the session. Tell Claude to avoid them, or handle them yourself.
- Prefer a separate Chrome profile for experiments, so your main logins are not in play.
- Treat page content as untrusted. A web page can contain text that tries to give Claude instructions.

### MCP servers

MCP (Model Context Protocol) servers give Claude extra tools: a database, a ticket system, a design tool. Run `/mcp` to see which servers are connected and their status.

The cost: each connected MCP server adds its tool descriptions to Claude's context on every message, whether you use it or not. Five servers you rarely use is a permanent tax.

Rules of thumb:

- **Prefer a CLI tool where one exists.** `gh` for GitHub, `notebooklm` for NotebookLM. A CLI costs nothing until called and returns only the output you asked for.
- Add an MCP server only when there is no good CLI and you will use it often.
- Review `/mcp` now and then. Disconnect what you do not use.
- Run `/context` to see how much space your tools take up.

### Hooks

Hooks are shell commands that Claude Code runs automatically at set moments. Claude does not decide to run them; the harness does. That makes them reliable for "always do X when Y".

They live in `settings.json` (your personal one is `~/.claude/settings.json`). Two useful events to start with:

- `SessionStart`: when a session begins. Good for loading a short status, such as `git status`, so Claude starts informed.
- `Stop`: when Claude finishes responding. Good for a notification so you can work on something else while it runs.

A simple example: beep when Claude finishes.

```json
{
  "hooks": {
    "Stop": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "powershell -NoProfile -Command \"[console]::beep(880,200)\""
          }
        ]
      }
    ]
  }
}
```

If your `settings.json` already has content, merge the `"hooks"` block in; do not paste a second top-level object. Hooks run with your permissions, so only add commands you understand.

### Connectors

Connectors link services such as email, calendar or cloud drives to your Claude account (set up in the Claude apps). They are how Claude reads your inbox for a voice study or checks your calendar. Like MCP servers, connected tools cost context, so enable the ones you use and check `/mcp` to see what is active in Claude Code.

### Choosing

| Need | Best fit |
|---|---|
| A service with a good CLI | The CLI, via the Bash or PowerShell tool |
| A web app with no API, or a logged-in page | Claude in Chrome |
| A service you use daily with no CLI | MCP server or connector |
| "Every time X happens, do Y" | Hook |

## Exercise

1. Set up the sandbox and start Claude:
   ```powershell
   New-Item -ItemType Directory -Force "$HOME\claude-learn\09-connections"
   Set-Location "$HOME\claude-learn\09-connections"
   claude
   ```
2. Run `/mcp`. Write down which servers (if any) are connected. Run `/context` and note how much space tools take.
3. Ask Claude: "Create `index.html` with a simple form that has a name field and a submit button that logs the name to the console."
4. If you have the Chrome extension installed: run `/chrome` to check it is connected. Then: "Open index.html in Chrome, type 'Test' into the name field, submit, and tell me what the console says." Do not let it trigger any alert dialogs.
5. Exit Claude. Back up your settings first:
   ```powershell
   Copy-Item "$HOME\.claude\settings.json" "$HOME\.claude\settings.backup.json" -ErrorAction SilentlyContinue
   ```
6. Add the `Stop` beep hook to `$HOME\.claude\settings.json` (merge it into existing content). Start `claude` again, ask any short question and listen for the beep.
7. Decide: is there one MCP server or connector you have that you could replace with a CLI, or remove? Note it.

## Check

- `$HOME\.claude\settings.json` is valid JSON and contains a `hooks` block with a `Stop` entry.
- The learner heard the hook fire (or can explain why it did not, and fixed it).
- `$HOME\claude-learn\09-connections\index.html` exists.
- If Chrome was used: the learner reports the console output Claude read back.
- The learner can state the context cost of MCP servers and why a CLI is preferred where one exists.
- The learner can name two browser safety rules.

## Level up (optional)

- Add a `SessionStart` hook that runs `git status --short` so each session starts knowing what has changed.
- Ask Claude to write a status line script at `~/.claude/statusline.ps1` that shows context used and your five-hour usage, and wire it in with `"statusLine": {"type": "command", "command": "powershell -NoProfile -File C:/Users/<you>/.claude/statusline.ps1"}` in `settings.json`. The script receives JSON on stdin with fields such as `context_window.used_percentage` and `rate_limits.five_hour.used_percentage`.
- Use Claude in Chrome to test a real project of yours end to end, then ask it to write the steps as a repeatable checklist.

## Sources

- Claude Code documentation, code.claude.com: Claude in Chrome, MCP, hooks, settings.
- Chrome Web Store listing, "Claude in Chrome".
