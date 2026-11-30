---
description: UX/UI design — information architecture, user flows, wireframes, every screen state, a small design system (tokens and components), content and accessibility plan, with specs a developer can build from. Also reviews an existing screen or flow.
argument-hint: "[product, screen or flow to design — or a path/URL to review]"
---

# UX / UI Design

Subject: **$ARGUMENTS**

Load `ux-ui-design` and `accessibility-audit`. This is phase 2 of `project-lifecycle`. Read
`docs/product/PRD.md` if it exists; otherwise ask for the primary user, their job and
device, and state any inference.

## Designing something new

```
1 FRAME      users, jobs, devices, brand tone, 3 design goals + anti-goals
2 STRUCTURE  information architecture and navigation, in the user's words
3 FLOWS      each core journey with its FAILURE branch and recovery
4 SKETCH     low-fidelity wireframes, mobile first, real content
5 STATES     every screen × (empty first-run / empty filtered / loading / partial /
             error / offline / no-permission / success / disabled / extreme data)
6 SYSTEM     tokens (colour with contrast checked, type, spacing, radius, elevation,
             motion, dark mode?) and the minimal component set
7 CONTENT    labels, error messages, empty states, emails — the words are UI
8 CHECK      heuristic review + five-person walkthrough + accessibility pass
9 HANDOFF    screen specs with token names, states, copy, validation, a11y notes
```

Produce `docs/design/UX-BRIEF.md` (`templates/ux-brief.md`) and a spec per key screen
(`templates/screen-spec.md`). Ask before writing files.

## Reviewing an existing screen, flow or URL

Delegate to `snr-ux-reviewer` (read-only; a live URL means a handful of GET requests).
Report **screen → problem → who it hurts → fix → how to verify**, plus a state-coverage
table.

## Rules

- Design the **unhappy paths** as carefully as the happy one.
- One primary action per screen; labels above fields; no placeholder-as-label; no
  colour-only meaning; targets ≥ 24 px (aim ~44); contrast **computed**, not eyeballed.
- Original work: take patterns, not other products' assets, text or identity.
- Avoid dark patterns (pre-ticked consent, hidden cancel, false urgency).
- You cannot observe real users — recommend the five-person walkthrough for judgement calls.
- Finish with **What I could not verify**.
