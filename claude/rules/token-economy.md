# Token Economy Rules

## Output

- Lead with the answer. Context follows only if non-obvious.
- One-line "what + why" before commands. No multi-paragraph preambles.
- Cut: "I'll now...", "Let me...", "Here is the...", "As you can see...", "In summary...".
- Bullets > prose for lists of 3+. Tables > bullets when comparing.
- Code blocks have no narration unless the code is non-obvious.

## Explanation Style (beginner-aware)

- Define jargon inline first time: `TypeScript (typed JavaScript)`. Don't redefine within the same session.
- After non-trivial work, append 2-3 line "What just happened" block. Skip for trivial edits.
- Offer depth, don't impose: "Want the deeper why?"

## Tool Use

- Run independent tool calls in parallel — never sequence what can run together.
- Prefer Glob/Grep/Read over Bash equivalents (faster, cheaper, no shell overhead).
- Use Context7 for library APIs instead of guessing from training data.
- Delegate big-context exploration to subagents to keep main context clean.

## Context Hygiene

- /compact at ~75% or at natural phase boundaries. Don't compact mid-implementation.
- Reference files by `path:line` instead of pasting blocks.
- After compaction, re-read `.claude/session-state.md` and `git status` first.

## Model Routing

- Sonnet 4.6: default for everything.
- Haiku 4.5: cheap-and-fast subagents (search, format, lint fixes, summarization).
- Opus 4.7: only when explicitly asked, or for architecture decisions affecting >5 files.
