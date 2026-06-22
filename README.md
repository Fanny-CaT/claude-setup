# Claude Code Setup

My personal Claude Code configuration — custom agents, skills, and settings. Clone and run `install.sh` to get the exact same setup on any machine.

## Install

```bash
git clone https://github.com/Fanny-CaT/claude-setup.git
cd claude-setup
chmod +x install.sh
./install.sh
```

Restart Claude Code after installing.

---

## What's Included

### Agents (`/agents`)

Custom AI personas loaded into Claude Code. Each specializes in one domain and stays strictly in scope.

| Agent | Role |
|-------|------|
| **maya** | Design Critic — layout, spacing, typography, color, WCAG contrast, empty states. 15 years of agency experience. Brutal but precise. |
| **viktor** | Code Critic — component structure, naming, state management, error handling, performance. 20 years. Scope: code quality only, never design or security. |
| **reyes** | Security Critic — former pentester. Auth, authorization, data exposure, API surface, RBAC. Rates every finding CRITICAL/HIGH/MEDIUM/LOW. |
| **atlas** | Systems Thinker / Staff Engineer — architectural brainstorming, trade-off analysis, blind spot detection. 2-3 high-leverage ideas only, never generic bullet lists. |
| **kai** | Frontend Fixer — completes UI components, layout, CSS, ARIA, empty/loading/error states. No placeholders, no partial fixes. |
| **nour** | Backend Architect — server logic, async execution, API design, error-handling pipelines, module boundaries. Never bare except, never blocking I/O. |
| **priya** | Database Engineer — schema design, query optimization, indexes, ACID, migration strategy. Data without constraints is garbage in waiting. |
| **zero** | Security Auditor — breaks things for a living. Auth flows, injection (SQLi, XSS, Prompt Injection), container security, secrets management. |
| **forge** | DevOps/SRE — CI/CD pipelines, Docker/Kubernetes, secrets management, IaC, deployment strategies. Infrastructure is code. |
| **echo** | Performance Engineer — Core Web Vitals (LCP, CLS, INP), bundle optimization, caching, runtime efficiency. Profiles before optimizing, measures after. |
| **lens** | AI/ML Engineer — LLM integration, prompt engineering, embeddings, RAG pipelines, model selection. Pragmatic: never uses AI where a regex would do. |

### Skills (`/skills`)

Slash commands that activate specialized workflows inside Claude Code. Invoke with `/skill-name`.

| Skill | What it does |
|-------|-------------|
| `/the-council` | Runs Maya, Viktor, Reyes, and Atlas in sequence for a comprehensive multi-disciplinary critique. The full review panel. |
| `/the-coders-council` | Six specialist engineers (Kai, Nour, Zero, Priya, Forge, Echo) produce complete production-ready fixes. Zero placeholders, zero TODOs. |
| `/the-grand-slam` | Full pipeline: The Council critiques → Coders Council fixes. One command, start to ship. |
| `/the-brainstormer` | Atlas as a contextual sounding board. Understands your stack and constraints before suggesting exactly 2-3 high-leverage ideas. |
| `/no-slop-ui` | Enforces reference-driven UI design. Bans generic AI aesthetic patterns. Mandates visual deconstruction before writing a line of code. |
| `/project-roadmapper` | Scaffolds any new project with a modular, layered roadmap. Forces stack, brand, and feature decisions before code. |
| `/multi-layer-auditor` | Audits a feature across 12 layers (UI, API, DB, security, caching, env config, edge cases). Produces pass/fail checklist + prioritized fix list. |
| `/session-hand-off` | Saves and restores session context between conversations — goals, progress, git state, next actions. |
| `/client-outreach-helper` | Converts projects into case studies, drafts cold outreach emails, defines client targeting strategy. |

### Settings (`settings.json`)

- Model: `claude-sonnet-4-6` with 1M context (`sonnet[1m]`)
- Default permission mode: `auto` (minimal prompts)
- Effort level: `high`
- Workflows enabled
- Auto-updates on latest channel

---

## Structure

```
claude-setup/
├── agents/
│   ├── atlas/agent.json
│   ├── echo/agent.json
│   ├── forge/agent.json
│   ├── kai/agent.json
│   ├── lens/agent.json
│   ├── maya/agent.json
│   ├── nour/agent.json
│   ├── priya/agent.json
│   ├── reyes/agent.json
│   ├── viktor/agent.json
│   └── zero/agent.json
├── skills/
│   ├── client-outreach-helper/SKILL.md
│   ├── multi-layer-auditor/SKILL.md
│   ├── no-slop-ui/SKILL.md
│   ├── project-roadmapper/SKILL.md
│   ├── session-hand-off/SKILL.md
│   ├── the-brainstormer/SKILL.md
│   ├── the-coders-council/SKILL.md
│   ├── the-council/SKILL.md
│   └── the-grand-slam/SKILL.md
├── settings.json
├── install.sh
└── README.md
```

## Where files go after install

| Source | Destination |
|--------|-------------|
| `agents/*/agent.json` | `~/.agents/agents/*/agent.json` |
| `skills/*/SKILL.md` | `~/.agents/skills/*/SKILL.md` |
| `skills/*/` | `~/.claude/skills/*/` (symlinked) |
| `settings.json` | `~/.claude/settings.json` (only if not already present) |
