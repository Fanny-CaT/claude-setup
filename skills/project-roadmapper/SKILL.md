---
name: project-roadmapper
description: Scaffolds any new project with a modular, layered roadmap. Forces explicit decisions on tech stack, brand intent, and feature scope before any code is written. Produces a prioritized build checklist across 6 layers plus a directory scaffold. Use when starting any new project or major feature.
---

# Project Roadmapper

Use this skill before any code is written when starting a new project or major feature.
It ensures work is modular, intentional, and never leaves a half-baked layer behind.

---

## Trigger Phrases
- "Start a new project: [name]"
- "Scaffold [project name]"
- "Let's roadmap [project]"
- "Plan the architecture for [project]"
- "Help me plan [thing]"

---

## Phase 0: Brand & Intent Clarification (Always First)

Before touching tech, extract the following. Ask as targeted multiple-choice questions — **one at a time**, wait for answer before moving to the next:

1. **What is the site/app trying to make the user feel?**
   (e.g., premium & exclusive / playful & approachable / efficient & trustworthy / powerful & technical)

2. **Who is the primary user?**
   (e.g., B2C shoppers / developers / small business owners / enterprise teams)

3. **What is the single most important action on the site?**
   (e.g., sign up / buy / read / explore / configure)

4. **What does the brand visually stand for?**
   (e.g., bold & dark / clean & minimal / warm & organic / sharp & technical)

5. **Are there reference sites or designs to draw from?**
   If yes, fetch and analyze them before proceeding to Phase 1.

> Do NOT proceed to tech decisions until intent is clear. A generic stack on top of unclear intent produces generic results.

---

## Phase 1: Tech Stack Decision

Present recommended stack based on project type. Always ask about hard constraints (no SSR? no Node? no external DB? budget limits?) before confirming.

| Project Type | Recommended Stack |
|---|---|
| Static portfolio / brochure | Vite + Vanilla TS + CSS Modules + GSAP |
| E-commerce / marketplace | Vite + React 19 + Tailwind v4 + Supabase |
| SaaS dashboard | Next.js 15 (App Router) + Tailwind v4 + Supabase / Firebase |
| Content-heavy / SEO-critical | Next.js 15 (SSG) + MDX + Tailwind v4 |
| Chrome Extension + backend | Manifest V3 + Fastify (Vercel) + Supabase |
| API / microservice | Node.js (ESM) + Fastify + Docker |
| CLI tool | Node.js (ESM) + Commander.js + ink |
| Mobile app | React Native (Expo) + Supabase |

---

## Phase 2: Scaffold the Modular Roadmap

Generate the project roadmap as a numbered Markdown checklist across these layers — in this exact order:

```markdown
## [Project Name] — Modular Build Roadmap

### Layer 1: Foundation
- [ ] Initialize repo, .gitignore, README
- [ ] Configure tech stack
- [ ] Set up design tokens (colors, typography, spacing scale)
- [ ] Establish base layout (shell, routing skeleton, nav placeholder)
- [ ] Configure CI/CD pipeline skeleton (GitHub Actions / Vercel)

### Layer 2: Design System & States
- [ ] Define full color palette and typography scale
- [ ] Build reusable base components (Button, Input, Card, Badge, Toast)
- [ ] Design all empty states — zero-content views must be intentional, not blank
- [ ] Design loading skeletons for all async data views
- [ ] Design error states for all failure paths
- [ ] Verify light/dark mode if applicable

### Layer 3: Core Feature — [Feature Name]
- [ ] Implement data model / DB schema with constraints
- [ ] Write DB migration (reversible)
- [ ] Build API route / server action with server-side validation
- [ ] Connect frontend to API with loading + error + success states
- [ ] Add input validation (client-side AND server-side)
- [ ] Write edge case handling (empty arrays, null values, network failure)

### Layer 4: Auth & Security
- [ ] Set up auth provider (Supabase Auth / Firebase Auth / NextAuth)
- [ ] Implement Row Level Security policies in DB
- [ ] Protect all API routes with auth middleware
- [ ] Handle session expiry gracefully on frontend
- [ ] Verify RBAC — users can only see/modify their own data

### Layer 5: Interaction & Polish
- [ ] Add micro-animations for key interactions (hover, focus, submit, load)
- [ ] Add user feedback for every action (toast notifications, disabled states, progress indicators)
- [ ] Implement keyboard navigation and focus traps where needed
- [ ] Verify responsive behavior across breakpoints
- [ ] Add `prefers-reduced-motion` escape for all animations

### Layer 6: Performance & Production Readiness
- [ ] Audit bundle size — lazy load non-critical chunks
- [ ] Add caching headers / stale-while-revalidate where relevant
- [ ] Optimize all images — correct formats, explicit dimensions, lazy loading
- [ ] Set up error monitoring (Sentry or structured console logging)
- [ ] Configure all environment variables — document every var in `.env.example`
- [ ] Final smoke test: empty state → add content → error state → success state
- [ ] Lighthouse audit — LCP < 2.5s, CLS < 0.1, INP < 200ms
```

---

## Phase 3: Project Folder Scaffold

After the roadmap is approved, scaffold the directory:

```
[project-name]/
├── src/
│   ├── components/     # Reusable UI components only
│   ├── features/       # Feature-specific modules (co-locate logic + UI)
│   ├── hooks/          # Custom React hooks
│   ├── lib/            # API clients, DB helpers, utilities
│   ├── styles/         # Global CSS, tokens, typography
│   └── types/          # Shared TypeScript interfaces and enums
├── public/             # Static assets
├── .env.example        # ALL required env vars with descriptions (never values)
├── README.md           # Setup, commands, architecture overview
└── ROADMAP.md          # The generated modular roadmap from Phase 2
```

---

## Guardrails

- **Never skip Phase 0.** If intent is unclear, the design will be generic.
- **Never start Layer 3 before Layer 2 is in place.** Building features on undefined design tokens creates debt.
- **Empty states are not optional.** Every view with zero data must have a designed state before feature work begins.
- **Never commit code without a `.env.example`.** Document every environment variable the day you add it.
- **If a feature spans multiple layers, mark it incomplete until ALL layers are checked off.** A half-implemented feature is a bug waiting to happen.
- **Layer 4 (Auth & Security) is never optional** for any feature that touches user data. Skip it only for fully public, anonymous projects.
