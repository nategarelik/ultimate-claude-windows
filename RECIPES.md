# Recipes — Copy-Paste Prompts for Common Tasks

Bookmark this page. Each recipe is a working prompt you can paste directly into Claude.

---

## Building Things

### Build a website from scratch
```
/start-project a [thing] site with [style]. Include [features].
```
Example: `/start-project a portfolio site with a dark editorial style. Include a projects gallery, an about page, and a contact form that emails me.`

### Add a feature to an existing project
```
In ~/Projects/<name>, add [feature]. Walk me through what you're changing.
```

### Deploy what I just built
```
Deploy ~/Projects/<name> to Vercel. Use the preview URL first, then promote to production once I confirm it looks right.
```

### Add authentication
```
Add Clerk auth to ~/Projects/<name>. Include a sign-in page, a protected /dashboard route, and a sign-out button.
```

### Add a database
```
Add a Postgres database (Neon via Vercel) to ~/Projects/<name>. Create a schema for [describe data]. Wire up the connection and write one example query.
```

### Build a mobile app
```
/start-project an Expo app for [purpose]. Test it on the iOS simulator when done.
```

---

## Learning

### Learn a new concept
```
/learn-this [concept]
```
Examples:
- `/learn-this how async/await works`
- `/learn-this what a database index is`
- `/learn-this React hooks`

### Understand existing code
```
/explain src/lib/auth.ts
```
Or paste the code directly.

### Do a deep dive
```
Teach me [topic] from zero to working knowledge. Build a small project with me as we go.
```
Example: `Teach me TypeScript from zero to working knowledge. Build a small project with me as we go.`

### Debug something I don't understand
```
This is broken: [paste error or describe]. Walk me through diagnosing it instead of just fixing it.
```

---

## Homework

### Get unstuck on a problem
```
/homework [paste the question]
```

### Get the answer when you're out of time
```
/homework [question]. Just give me the answer — I'll review it after.
```

### Check work you already did
```
Here's my answer to [problem]: [paste]. Is it right? If not, what's wrong and why?
```

### Write an essay outline
```
I have to write a [length] essay on [topic] for [class]. Help me build an outline with a thesis. I'll write the paragraphs.
```

### Study for an exam
```
Quiz me on [topic] at the level of a [course] exam. One question at a time. Tell me if I'm wrong and why.
```

---

## Day-to-Day Life Stuff

### Research a topic
```
Research [topic]. Give me the top 5 things I should know, with sources.
```

### Summarize a document
```
Read [path or paste]. Give me the 3 most important takeaways and any action items.
```

### Plan something
```
Help me plan [thing]. Ask me what I need, then build the plan.
```
Examples: a trip, a study schedule, a project timeline.

### Write a professional email
```
Write an email to [recipient] about [topic]. Tone: [casual/formal/firm]. Length: short.
```

### Make a decision
```
I'm trying to decide between [A] and [B] for [purpose]. Lay out tradeoffs and make a recommendation.
```

---

## Workflow Power Moves

### See if your setup is fully tuned
```
/optimize
```

### Compact context when sessions get long
```
/compact
```
Run this when Claude feels slow or you've been working a while. It summarizes the conversation so far without losing what matters.

### Switch to fast mode (3x faster, slight capability tradeoff)
```
/fast
```

### Start a fresh project but keep your setup
```
/clear
```
Wipes the conversation. Your config and skills stay loaded.

### Save the session for later
```
Save this session as [name].
```
Resume later with `/resume`.

### Run multiple things in parallel
```
Do these three things at the same time: 1) [task] 2) [task] 3) [task]
```
Claude will fan out subagents — much faster than sequential.

---

## When You Don't Know What to Ask

```
I want to [vague goal]. What are my options and which would you recommend?
```

This is always a fine prompt. Claude will frame the problem and give you a path forward.
