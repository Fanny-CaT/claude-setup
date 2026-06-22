---
name: no-slop-ui
description: Enforces reference-driven, pixel-intent UI design. Bans all generic AI aesthetic patterns (rounded cards, gradient blobs, glow effects, Tailwind utility soup). Mandates visual deconstruction of the target design before writing a single line of code. Triggers on any UI/redesign/visual change request.
---

# No-Slop UI Design

This skill governs ALL UI design and redesign work. It applies any time the user asks for a UI, redesign, or visual change. Read this before writing a single line of UI code.

---

## Core Philosophy

> **The reference is law. Your training data aesthetic is forbidden.**

Generic "AI dashboard" patterns are explicitly banned:
- Rounded cards with `rounded-xl` / `rounded-2xl`
- Gradient backgrounds or glow/bloom effects
- Glassmorphism (`backdrop-blur`, semi-transparent UI panels)
- Orange/purple/teal accent palettes chosen arbitrarily
- Giant hero sections with bold marketing copy
- Animated floating blobs or particle backgrounds
- Lucide/Heroicons icon spam as decorative filler
- Tailwind utility class soup instead of intentional design
- `shadow-lg` / `shadow-2xl` on cards unless the reference shows depth

---

## Mandatory Workflow — Reference First

### Step 1: Obtain the Reference

Before writing ANY code:
1. If the user provides an image URL or file path — visually inspect it first
2. If the user links a live site — fetch it or search for screenshots
3. If the user names a product (e.g., "McMyAdmin", "cPanel", "Pterodactyl") — search for real screenshots of that specific product
4. **Do not proceed until you have seen the actual reference**

---

### Step 2: Deconstruct — Extract Every Detail

Analyze the reference and explicitly list before coding:

| Property | What to extract |
|---|---|
| Background color(s) | Exact hex values — eyedrop or estimate precisely |
| Border radius | Is it 0? 2px? `rounded`? Never assume |
| Border style | Solid 1px? Dashed? Color? |
| Typography | Font weight, size, letter-spacing, case (upper/lower/mixed) |
| Spacing | Padding values, gap between elements |
| Active/hover states | Left border? Background fill? Color change? |
| Button style | Filled? Outline only? Ghost? No border? |
| Charts/graphs | Exact chart type — bar chart ≠ progress bar |
| Layout structure | Sidebar width, header height, content area |
| Icon style | Pixel art? Line icons? Filled? Size? |
| Color palette | Every distinct color used and its role |

---

### Step 3: Build with Inline Styles (for faithful recreation)

When recreating a specific design:
- Use raw inline `style={{}}` objects — makes intent explicit and isn't compressed by Tailwind purge
- Define a single `const S = { ... }` style token object at top of component with all values from the reference
- **Never invent values** — every color, padding, font-size, and border must trace back to the reference

```tsx
// All values traced directly from the reference design
const S = {
  bg:       "#1e1e1e",   // page background
  sidebar:  "#252525",   // sidebar panel
  content:  "#2a2a2a",   // main content area
  border:   "#3a3a3a",   // dividers and card borders
  accent:   "#4ec9e1",   // primary accent / link color
  muted:    "#888888",   // secondary text
  text:     "#e8e8e8",   // primary text
  danger:   "#cc3333",   // destructive action
  success:  "#44aa44",   // success / confirmation
};
```

---

### Step 4: Cross-Check Before Submitting

Before calling the code done, verify each element against the reference:

- [ ] Background colors match reference
- [ ] Corner radius matches (often 0 in professional tools)
- [ ] Nav item active state matches exactly
- [ ] Buttons use correct style (outline vs. filled vs. ghost)
- [ ] Font weight and size matches reference character
- [ ] Charts are the correct chart type
- [ ] No elements added that don't exist in the reference
- [ ] No elements from the reference were omitted

---

## What "Faithful" Means

**Faithful = pixel-intent accurate.** You are not "inspired by" the reference — you are rebuilding it as a functional web app. Differences in exact pixel measurements are acceptable; differences in visual character are not.

| Aspect | Faithful ✅ | Unfaithful ❌ |
|---|---|---|
| McMyAdmin buttons | Outline-only, sharp corners, colored border matching text | Filled buttons with `rounded-lg` and drop shadows |
| Professional tool nav | Flat background, left-border active state | Pill-shaped active items, orange highlight |
| Specific bar charts | Vertical bar histograms matching the reference | Horizontal Tailwind progress bars because "close enough" |
| Dark theme | Exact `#1e1e1e` / `#252525` / `#2a2a2a` hierarchy | Generic `bg-zinc-900` without visual contrast |

---

## Banned Patterns

The following are NEVER acceptable when recreating a specific reference:

1. **`rounded-xl`, `rounded-2xl`, `rounded-full`** on panels/cards unless the reference uses them
2. **Gradient text or background gradients** unless explicitly in the reference
3. **`shadow-lg`, `shadow-2xl`** drop shadows on cards unless the reference shows depth
4. **Glow effects** (`box-shadow: 0 0 20px color`) unless the reference uses them
5. **Adding features not in the reference** — no sparklines, badges, or "improvements" not in the original
6. **Using a named color palette** without it coming from the reference
7. **Lucide icons as decorative fillers** — only use icons that map to icons in the reference

---

## When the User Says "Don't Make AI Slop"

This is a direct instruction to apply this skill in full. It means:
- Stop and obtain the reference before writing code
- Deconstruct it completely
- Build with surgical precision using the style token pattern
- Add nothing not in the reference
- Do not soften edges, add gradients, or make it "prettier" by AI standards

**The user's taste > your training data aesthetic. Always.**
