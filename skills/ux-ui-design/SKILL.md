---
name: ux-ui-design
description: UX and UI design for software — information architecture, user flows, wireframes, usability heuristics, a small design system (tokens, components, states), responsive layout, forms, tables, microcopy, empty/loading/error states, onboarding, dark mode, motion and handoff to developers. Use when the user says "design the UI", "UX", "wireframe", "user flow", "design system", "layout", "style guide", "colors and fonts", "make it look professional", "make it user friendly", "onboarding flow", "empty state", "form design", "dashboard design", "mobile design", "dark mode", "usability", "diseño de interfaz", "experiencia de usuario", "wireframes" or "guía de estilo"; in phase 2 of any new project; and when reviewing a screen for usability. By Devleck.
license: MIT
---

# UX / UI Design

Design is deciding, before code, what the product does when someone uses it — and
what it does when they cannot, get lost, make a mistake or have a bad connection.
Visual polish is the last 10 %; behaviour, clarity and states are the first 90 %.

**Scope:** the user's own product. Original work: take inspiration from patterns, not
copies of other products' assets, text or distinctive visual identity. Pair with
`accessibility-audit` — accessibility is designed in, not tested in.

**Outputs:** `templates/ux-brief.md` (flows, IA, principles, tokens) and
`templates/screen-spec.md` per key screen, ready for `frontend-engineering`.

---

## The order of work

```
 1  FRAME      users, jobs, devices, constraints, brand tone  (from the PRD)
 2  STRUCTURE  information architecture: what exists, how it is grouped and named
 3  FLOWS      the core journeys step by step, including failure and recovery
 4  SKETCH     low-fidelity wireframes — layout and hierarchy before colour
 5  STATES     every screen in every state (empty, loading, error, partial, offline, denied)
 6  SYSTEM     tokens and components — reuse beats one-off pixels
 7  CONTENT    labels, errors, empty states, emails — the words are UI
 8  CHECK      heuristic review + a five-person walkthrough + accessibility pass
 9  HANDOFF    specs a developer can build without guessing
```

Do not open a visual editor before steps 2–3 exist on paper. A beautiful screen in a
broken flow is a beautiful failure.

---

## 1. Structure before style

**Information architecture.** List every object the user deals with (invoice, client,
project), group by *how the user thinks*, name things in **their** words (card-sort with
three or four real users if you can). Aim for a navigation with **≤ 7 top-level items**,
depth ≤ 3 clicks to anything common, and one obvious home. Check: can a first-time
visitor say what this is and where to start within five seconds?

**Flows.** For each core job in the PRD draw: entry point → steps → decision points →
success → **what if it fails** → how to recover. Count steps and required fields;
remove every one that is not essential. A flow without a failure branch is
unfinished.

**Principles that carry most of the weight**
- **One primary action per screen**, visually dominant; secondary actions quieter.
- **Recognition over recall** — show options; don't make users remember.
- **Visible system status** — always say what is happening and what will happen next.
- **Forgiveness** — undo beats "are you sure?"; confirm only the irreversible.
- **Consistency** — same thing, same look, same word, everywhere.
- **Progressive disclosure** — common first, advanced behind a clear door.
- **Defaults that are right for most** — the default is the decision for 80 % of people.

Details: `references/ux-process.md`.

## 2. States — where products are won or lost

Specify **every state of every screen and component**:

| State | Question to answer |
|---|---|
| **Empty (first use)** | What does a brand-new user see? Teach and offer the first action |
| **Empty (after filter/search)** | Why nothing, and how to widen it |
| **Loading** | Skeleton or progress that holds the layout; never a blank page |
| **Partial / slow** | What shows first; what is still loading |
| **Error (recoverable)** | What happened, what to do, retry; keep the user's input |
| **Error (fatal)** | Helpful page with a way out and a way to report |
| **Offline / flaky** | What works, what is queued, what the user is told |
| **No permission** | Why, and who can grant it |
| **Success / confirmation** | Clear, calm, with the next step |
| **Disabled** | Why it is disabled (tooltip or helper text) |
| **Long content / extreme data** | Names of 80 characters, 10 000 rows, right-to-left text |

`references/screen-states-and-content.md` has the full matrix and the copy rules.

## 3. A small design system

Even a solo project benefits from ~10 decisions made once (`references/ui-system.md`):

- **Colour tokens** — a neutral scale, one brand colour, semantic colours (success,
  warning, danger, info); **text and UI contrast checked** (WCAG 2.2: 4.5:1 body text,
  3:1 large text and UI components)
- **Type scale** — one or two families, 5–7 sizes on a ratio, line-height, measure
  (45–75 characters for body copy)
- **Spacing scale** — a base unit (4 or 8 px) and multiples; nothing off-scale
- **Radius, elevation, borders** — three levels each, no more
- **Components** — button (primary/secondary/tertiary/destructive), input, select,
  checkbox/radio/switch, modal, toast, table, tabs, card, navigation, empty state
- **Icons** — one set, consistent stroke; always with text or an accessible name when
  meaning is not obvious
- **Motion** — short, purposeful, respects *reduced motion*
- **Dark mode** — decide now; semantic tokens make it cheap, hard-coded hex makes it a
  rewrite

Store as design tokens (name → value) so design and code share one source.

## 4. Responsive and platform

Design **mobile first**: content hierarchy forced to its essentials, then expand.
Plan breakpoints by content, not devices; touch targets ≥ 24×24 CSS px (WCAG 2.2 AA
minimum) and ideally ~44 px; thumb-reachable primary actions; no hover-only
functions; respects text zoom and orientation. For native apps follow the platform's
current human-interface guidelines — check the current documents.

## 5. Forms, tables and data

Most business software is forms and tables; most usability pain lives there.

- **Forms:** one column; labels above fields (always visible, not placeholders);
  ask for the minimum; mark optional rather than required if most are required;
  inline validation *after* the user leaves a field, specific messages next to the
  field **and** a summary; keep input on error; sensible input types and autocomplete
  attributes; don't block paste; show password option; one primary action.
- **Tables:** align numbers right, text left; sortable/filterable only where useful;
  sticky header; pagination or virtualisation; row actions discoverable; bulk actions;
  responsive plan (cards or horizontal scroll with visible affordance); empty and
  loading states; export.
- **Dashboards:** answer a question per widget; lead with the one number that matters;
  compare against a target or prior period; avoid decorative charts.
- **Search:** forgiving, with recent and suggestions; zero-results help.
- **Notifications:** only what the user can act on; user controls frequency.

## 6. Content is interface

Write labels as verbs ("Save changes", not "Submit"); error messages that say what
happened, why, and what to do, without blame; empty states that teach; consistent
terminology; plain language (aim for a reading level the whole audience can handle);
dates, numbers and currency formatted for the locale. Decide tone with the brand
(friendly, formal, playful) and keep a short voice guide.

## 7. Check before building

- **Heuristic review** against the ten classic usability heuristics
  (`references/ux-process.md`) — an hour.
- **Five-person walkthrough** of the prototype on the core task — five users typically surface most
  usability problems; watch silently, note where they hesitate or err.
- **Accessibility pass** — keyboard path, focus order and visibility, contrast, labels,
  error identification, reduced motion (`accessibility-audit`).
- **Content pass** — read every string aloud.

## 8. Handoff

A developer should be able to build from the spec with no guesses: layout per
breakpoint, token names (not hex), component states, copy, validation rules, empty and
error behaviour, accessibility notes (roles, labels, keyboard), and analytics events.
Use `templates/screen-spec.md`. Keep design and code in sync: when a component
changes, update the token or spec at the same time.

---

## What people get wrong

- **Designing only the happy path** — the angry path is where users decide to leave.
- **Placeholders as labels**, low-contrast grey text, icon-only buttons with no name.
- **Too many choices on one screen**; five equal-weight buttons.
- **Hover-only interactions**, gestures with no visible alternative.
- **Inventing a design system per screen** — inconsistency reads as unreliability.
- **Skipping real users** because "it's obvious to me". It is obvious to you.
- **Dark patterns** — pre-ticked consent, hard-to-find cancel, misleading urgency.
  They hurt trust and are increasingly regulated.
- **Pixel-perfect before flow-correct.**
- **Ignoring content length, translation and extremes.**

## Report format (design review)

Findings as **screen → problem → why it matters (which user, which task) → fix →
how to verify (e.g. "5/5 testers complete X unaided")**, ordered by severity; end with
**What I could not verify** (e.g. no real users tested).

---

## References and templates

- `references/ux-process.md` — research-lite, IA, flows, wireframes, usability heuristics, testing
- `references/ui-system.md` — tokens, type, colour/contrast, spacing, components, responsive, dark mode, motion
- `references/screen-states-and-content.md` — the state matrix, onboarding, errors, microcopy, localisation
- `templates/ux-brief.md` · `templates/screen-spec.md`
- Related: `accessibility-audit`, `frontend-engineering`, `product-discovery`, `web-presence-audit`, `performance-engineering`
