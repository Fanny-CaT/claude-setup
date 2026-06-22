---
name: session-hand-off
description: Save and restore session context (goals, progress, plans, git state, next actions) to hand off work between sessions without losing momentum. Use when ending a long session or picking up where you left off.
---

# Session Hand-off

This skill saves the context of the current session and restores it in a new session so work can continue without rebuilding context from scratch.

---

## Workflow A: Exporting (Saving) Context

When the user says "Save session context", "Export session", "Hand off", or "Save my place":

1. **Gather Active Context:**
   - Current goal / primary objective of this session
   - Steps completed in this session (from conversation history)
   - Current git status — run `git status` and `git log --oneline -10`
   - Modified files — list paths and briefly describe what changed
   - Any blockers or outstanding questions

2. **Format the Handoff Document:**

```markdown
# Session Handoff — [date]

## Primary Goal
[What this session was trying to accomplish]

## What Was Completed
- [Step completed]
- [Step completed]

## Current State
- Branch: [branch name]
- Modified files:
  - `[file]` — [what changed]
  - `[file]` — [what changed]
- Uncommitted changes: [yes/no — if yes, describe]

## Blockers / Open Questions
- [Issue or question that needs resolution]

## Next Actions (in order)
1. [Immediate next step]
2. [Step after that]
3. [Step after that]

## Context Notes
[Any domain-specific context that a fresh session won't know — architectural decisions made, constraints discovered, preferences expressed by the user]
```

3. **Save the file** to `~/.claude/handoff.md`

4. **Confirm to user:** "Handoff saved to `~/.claude/handoff.md`. In your next session, say 'Restore session handoff' to resume from this point."

---

## Workflow B: Importing (Restoring) Context

When the user says "Restore session handoff", "Load handoff", or "Pick up where we left off":

1. **Read the handoff file** at `~/.claude/handoff.md` (or a path provided by the user)

2. **Report Status to user:**
   ```
   ## Restored Session Context

   **Goal:** [restored goal]
   **Completed:** [N] steps completed last session
   **Next action:** [first item from Next Actions list]

   Ready to continue. Say "go" and I'll start on [next action].
   ```

3. **Wait for the user to confirm before starting work.** Don't immediately start executing — let them redirect if needed.

---

## Guardrails

- **Always save the handoff before the user ends the session.** If the user says "I'm done for today" or "let's stop here", proactively offer to save context.
- **Context notes must include non-obvious constraints.** If a specific library was ruled out, an architecture was decided, or a user preference was expressed, it goes in Context Notes.
- **Never assume the next session will remember anything.** Write the handoff as if for a completely fresh start.
