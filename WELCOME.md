# Welcome to Your Ultimate Claude Code Setup

You have a senior engineer, tutor, research assistant, and project builder living in one app. This page tells you what to try first.

---

## How to Talk to Claude

Just describe what you want in plain English. You don't need to learn syntax or memorize commands. The slash commands below are shortcuts — not requirements.

**Good:** "Build me a website for tracking my workouts"
**Also good:** `/start-project workout tracker`

Both work. Pick whichever feels natural.

---

## The Five Commands That Cover 90% of What You Need

| Command | What it does | Example |
|---------|--------------|---------|
| `/start-project <idea>` | Scaffolds a new app/site, opens it in VS Code | `/start-project portfolio site with a dark theme` |
| `/learn-this <topic>` | Tutor mode — explains a concept with examples | `/learn-this what is an API` |
| `/explain <file or code>` | Walks you through code line by line | `/explain src/app/page.tsx` |
| `/homework <question>` | Socratic help that teaches instead of just answering | `/homework derivative of sin(2x)` |
| `/optimize` | Verifies your Claude setup is fully tuned | `/optimize` |

---

## What's Already Set Up For You

- **Sonnet 4.6 with deep thinking** — the strongest coding model, max reasoning budget
- **Auto-formatting** — your code gets cleaned up after every edit, automatically
- **Auto-updating plugins** — runs weekly in the background. You'll never have stale tools.
- **Permissive permissions** — no friction. Claude can run anything without asking. (Your accounts are secured separately.)
- **Live docs lookup** — Claude checks Context7 for current library APIs instead of guessing
- **Specialized agents** — tutor, project-starter, homework-helper, code-reviewer, planner, security-reviewer, and ~40 more
- **Skills** — 200+ specialized workflows auto-loaded when relevant (no manual selection needed)

---

## One-Time Setup (after installer)

The installer copies all the config files but doesn't install plugins (those need an interactive marketplace pick). Open the Claude desktop app and:

1. Type `/plugin` and add the marketplaces shown
2. Install: `superpowers`, `vercel`, `expo`, `ui-ux-pro-max`, `skill-creator`, `agent-sdk-dev`, `context7`
3. Type `/optimize` — should report `OPTIMIZED`

After that, plugin updates run weekly in the background. You don't have to think about it again.

## First Day: Try These In Order

1. `/optimize` — confirms everything is wired up correctly. Should be all green.
2. `/learn-this what claude code can do` — quick orientation
3. `/start-project a personal homepage` — feel the full pipeline end to end
4. Open the project in VS Code (it auto-opened) and ask Claude to "add a contact form"
5. When done: just close the desktop app. Session auto-saves.

---

## How to Get the Most Out of This

**Be ambitious.** "Build me a multiplayer game" is a fine prompt. Claude will pick a stack, scaffold it, and walk you through what's happening.

**Ask "why" freely.** Every time Claude does something you don't recognize, ask "explain that". You'll learn faster from a real codebase than from a tutorial.

**Don't pre-organize.** Just start. Projects live in `C:\Users\<you>\Projects\`, school stuff in `C:\Users\<you>\Documents\School\`. Claude knows where things go.

**Trust the defaults, override when curious.** The config picks expert defaults — Next.js, TypeScript, Tailwind, Vercel. If you want to learn a different stack, say so.

---

## When Something Feels Off

Run `/optimize`. It self-diagnoses and fixes most issues. If that doesn't work, see `TROUBLESHOOTING.md`.

---

## What to Read Next

- `RECIPES.md` — copy-paste prompts for 15 common tasks
- `TROUBLESHOOTING.md` — when something breaks
