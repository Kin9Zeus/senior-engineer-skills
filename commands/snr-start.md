---
description: Start a new project the guided way — a gated, phase-by-phase path from idea to launch (discovery, UX/UI, architecture, git/GitHub, backend, frontend, testing, security, SEO/GEO, release) with a coverage matrix so nothing is missed. Works for beginners and experts.
argument-hint: "[what you want to build — or 'continue' to resume]"
---

# Start a Project, Phase by Phase

Project: **$ARGUMENTS** (if empty, ask what they want to build).

Load the `project-lifecycle` skill and follow it; load `senior-engineer` for the
non-negotiable bar. If `docs/project/PHASES.md` already exists, **resume from it** — do
not restart at phase 0.

This command **guides**: it asks, proposes, builds the artefacts with the user's go-ahead,
and records everything. It guarantees every area is *considered and recorded* — not that
the result is flawless. Say so if asked.

## Phase 0 — Frame (ask only what you cannot infer)

1. **What is it, for whom, and why would they use it?** (one sentence each)
2. **What kind of software?** web app · marketing site · e-commerce · API · mobile ·
   desktop · CLI/library · bot/automation · data/AI · game · extension · internal tool
3. **How experienced are you building software?** *new · some · a lot* — it changes how I
   explain, **never** the quality bar. (Default: guided.)
4. Money, personal data, children, health, regulated activity? (Raises depth everywhere.)
5. Deadline, budget, who else is involved.

Then write the five-line brief (`templates/project-brief.md`), create
`docs/project/PHASES.md` from `templates/phase-plan.md`, **pre-mark obvious ➖ rows with a
reason**, and confirm with the user before going on.

## Then run the phases, one at a time, visibly

```
0 Frame → 1 Discover & define → 2 Design the experience → 3 Architect → 4 Foundation
→ 5 Build in slices → 6 Harden → 7 Release → 8 Operate & evolve
```

For each phase: **announce** (goal, what we will decide) → **ask** only what changes the
outcome and state defaults for the rest → **do** the work with the specialist skills →
**show** the decisions and trade-offs and get a yes → **record** (PHASES.md, matrix, ADRs)
→ **gate** (every row ✅ / ➖ with reason / ⏳ with owner and date — no ❓) → **name the next
phase**.

| Phase | Specialist skills |
|---|---|
| 1 | `product-discovery` |
| 2 | `ux-ui-design`, `accessibility-audit` |
| 3 | `project-blueprint`, `database-engineering`, `api-contracts`, `security-hardening` |
| 4 | `git-github-workflow`, `devops-platform`, `observability-slo` |
| 5 | `backend-engineering`, `frontend-engineering`, `testing-strategy` |
| 6 | `security-hardening`, `privacy-compliance`, `accessibility-audit`, `performance-engineering`, `web-presence-audit` (SEO + GEO) |
| 7 | `release-readiness` |
| 8 | `observability-slo`, `security-incident-response`, `project-audit` |

## Rules

- **Show the plan before building it.** No disappearing for twenty tool calls.
- **Raise the hidden requirements proactively** (`references/hidden-requirements.md`), in
  batches of five with a recommended default each.
- **Refuse to over-engineer.** A modular monolith on a managed platform is the default.
- **Cut scope, never the bar:** security baseline, backups, accessibility basics, tests on
  the core transaction, deletion path, a way back from a bad deploy.
- **Destructive or outward-facing steps need explicit confirmation:** publishing a repo,
  deploying to production, spending money, deleting data.
- **Never fabricate** versions, prices, limits or policies — "check the current
  documentation".
- **Guided mode:** one decision at a time, plain words, why it matters, a command to see it
  work, a glossary in `docs/project/GLOSSARY.md`.

## At the end of every turn

State: current phase · what was decided · open ❓/⏳ rows · what you need from the user next.
Finish with **What I could not verify**.
