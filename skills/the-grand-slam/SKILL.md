---
name: the-grand-slam
description: Full-pipeline review AND fix pass — runs The Council (4 critics) immediately followed by The Coders Council (6 fixers) in one unified session. The critics' findings are automatically handed off to the fixers. Use when you want the complete critique-to-production-code pipeline in one shot.
---

# The Grand Slam

This skill runs the complete pipeline: **critique → synthesize → fix**.

It chains `/the-council` and `/the-coders-council` into a single, unified session where the critics' findings become the fixers' briefing. The Council does not need to be re-invoked. The handoff is automatic.

---

## Execution Order

### STEP 1 — The Council Reviews

Run the full four-critic review from `/the-council`:
- Maya (Design)
- Viktor (Code Quality)
- Reyes (Security)
- Atlas (Systems Architecture)

Each critic delivers their full review. At the end, produce the **Council Summary** — a merged, severity-ordered list of all critical findings.

---

### STEP 2 — The Handoff Brief

After the Council Summary, produce a structured briefing document that the Coders Council will use as their mandate:

```
---
## HANDOFF BRIEF — FOR THE CODERS COUNCIL

### Critical Fixes (must ship)
- [Finding from council with source critic noted]

### Major Fixes (should ship)
- [Finding...]

### Minor Fixes (nice to have)
- [Finding...]

### Out of Scope (acknowledged, not fixing in this pass)
- [Finding...] — reason: [why deferred]
---
```

The user may edit the handoff brief before the Coders Council begins. If they say "proceed" or "go", continue without changes. If they edit, incorporate their changes before Phase 1.

---

### STEP 3 — The Coders Council Fixes

Run the full three-phase process from `/the-coders-council`, but using the Handoff Brief as the audit findings (skip Phase 1 — it's already done by the critics). Jump directly to Phase 2 (Cross-Check) and Phase 3 (Fixes).

The fixers work strictly from the Handoff Brief — they do not re-audit, they execute.

---

## Output Summary

After all fixes are complete, produce a **Grand Slam Completion Report**:

```
---
## Grand Slam Completion Report

### What Was Fixed
| Finding | Specialist | Status |
|---|---|---|
| [Maya #1 — empty state missing] | Kai | ✅ Fixed |
| [Reyes #1 — API key exposed] | Zero + Forge | ✅ Fixed |
| ... | ... | ... |

### What Was Deferred
| Finding | Reason |
|---|---|
| [Atlas #2 — migrate to microservices] | Out of scope for this pass |

### Next Recommended Action
[One sentence on what to tackle next]
---
```

---

## Rules

- The Council speaks first. Always. The fixers do not interrupt the critics.
- The Handoff Brief is the source of truth for fixers. They do not expand scope beyond it without asking the user.
- No placeholder code. No partial fixes. A `// TODO` in Phase 3 is a failure state.
- If a critic finding has no corresponding fixer (e.g., a business decision), it goes to "Out of Scope" in the brief.
