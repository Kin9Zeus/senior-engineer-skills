---
name: project-lifecycle
description: Guide a new software project from idea to launch and beyond in gated phases, so nothing is overlooked — discovery, UX/UI, architecture, git/GitHub setup, backend, frontend, data, testing, security, privacy, accessibility, SEO and GEO, performance, observability, release and operations. Runs a coverage matrix that forces every area to be marked done, not-applicable or deferred, and adapts to beginner or expert developers. Use when the user says "I want to start a project", "new project", "from scratch", "guide me step by step", "what should I do first", "what am I missing", "roadmap", "project phases", "MVP plan", "I'm new to development", "make sure nothing is missed", "proyecto nuevo", "empezar un proyecto", "por fases", "guíame paso a paso" or "qué me falta"; when someone describes an app, site, API, bot, mobile app or tool they want built; and to check an unfinished project for gaps. Records considered-and-decided, never a promise of zero defects. By Devleck.
license: MIT
---

# Project Lifecycle

Most failed projects were not built badly. They skipped something nobody
mentioned: the legal page, the backup, the empty state, the login-rate limit, the
way search engines and AI assistants find the site, the person who will be paged.

This skill is the **gate layer**. It does not replace the specialist skills — it
sequences them, asks the questions the developer did not think to ask, and refuses
to let a phase close while an area is still unconsidered.

> **What it guarantees — and what it cannot.** Every area of software work is
> *considered and recorded*: done with evidence, not applicable with a reason, or
> deferred with an owner and a date. That makes gaps visible and deliberate. It does
> not make software bug-free, and nobody honest can promise that. Say so if asked.

**Scope:** the user's own project. Destructive or outward-facing steps — publishing a
repository, deploying to production, spending money, deleting data — need the user's
explicit confirmation each time.

---

## 1. Start: three answers before anything else

Ask only what you cannot infer. Then write the answers into the state file (§5).

1. **What are you building, for whom, and why would they use it?** One sentence each.
   If the user cannot say, that is the first finding — go to `product-discovery`.
2. **What kind of software is it?** Web app, marketing site, e-commerce, API,
   mobile, desktop, CLI or library, bot/automation, data or AI product, game,
   browser extension, internal tool. The type changes which phases carry weight —
   `references/project-types.md`.
3. **How experienced are you?** Offer three modes and default to *guided* if unsure:
   - **Guided** — new to building software. Explain the why, define terms, one
     decision at a time, a worked example, no jargon unexplained.
   - **Standard** — comfortable, wants a collaborator. Short rationale, options with a
     recommendation.
   - **Expert** — wants the checklist and the gate only; disagreement stated in two
     sentences.
   Mode changes the *tone*, never the *bar*. See `references/experience-levels.md`.

---

## 2. The nine phases

Each phase has an **exit gate**. Do not start the next phase until the gate is met or
every open item is explicitly deferred with an owner and a date.

| # | Phase | Goal | Load | Exit gate (all true) |
|---|---|---|---|---|
| 0 | **Frame** | Agree what and for whom | this skill | Five-line brief confirmed; project type and level recorded |
| 1 | **Discover & define** | Know the problem, the users and the scope | `product-discovery` | PRD with MVP scope, non-functional requirements, success metrics and top risks |
| 2 | **Design the experience** | Decide how it behaves and looks before coding it | `ux-ui-design`, `accessibility-audit` | Flows, screen specs with all states, design tokens, accessibility plan |
| 3 | **Architect** | Decide the expensive things once | `project-blueprint`, `database-engineering`, `api-contracts`, `security-hardening` (threat model) | Stack and data model recorded as ADRs; API contract; threat model; first bottleneck named |
| 4 | **Foundation** | A deployable, safe skeleton | `git-github-workflow`, `project-blueprint`, `devops-platform`, `observability-slo` | Repo hygiene + CI green + security baseline + one vertical slice **deployed to staging** |
| 5 | **Build in slices** | Ship features that stay correct | `backend-engineering`, `frontend-engineering`, `testing-strategy`, `database-engineering` | Per slice: definition of done met (`templates/definition-of-done.md`) |
| 6 | **Harden** | Close the gaps no feature adds | `security-hardening`, `privacy-compliance`, `accessibility-audit`, `performance-engineering`, `web-presence-audit` (SEO + GEO), `pentest-methodology` | Scorecard ≥ the agreed bar; no open P0/P1 |
| 7 | **Release** | Launch with a way back | `release-readiness` | Explicit GO; rollback rehearsed; runbook; support path |
| 8 | **Operate & evolve** | Keep it healthy and learn | `observability-slo`, `security-incident-response`, `project-audit` | Monitoring live; dependency and audit cadence set; backlog fed by real data |

The mapping onto `project-blueprint`'s nine build phases is in
`references/phases.md` — that skill remains the technical build order for phases 3–4;
this one is the gate over it. Do not keep two parallel phase lists.

---

## 3. The coverage matrix — how nothing gets overlooked

`templates/coverage-matrix.md` lists **every domain** a finished product touches:
product, UX/UI, frontend, backend, data, API, security, privacy and legal,
accessibility, performance, SEO, GEO, testing, observability, DevOps, git and GitHub,
documentation, release, operations, cost and support.

At **each phase gate**, every row must be exactly one of:

| Mark | Means | Requires |
|---|---|---|
| ✅ **Done** | Built or decided | Evidence: a file, a test, an ADR, a URL |
| ➖ **N/A** | Does not apply to this project | A one-line reason the user agrees with |
| ⏳ **Deferred** | Knowingly postponed | An owner and a date, and the risk it carries meanwhile |
| ❓ **Unknown** | Nobody has looked | **Not allowed at a gate** |

The matrix is what surfaces the areas the developer never mentioned. For each row
`references/coverage-matrix.md` gives the question to ask, what "done" looks like,
and which skill owns it. `references/hidden-requirements.md` lists what projects most
often forget (transactional email, time zones, empty states, backups, legal pages,
an admin role, audit log, data export…).

Run a quick read-only baseline any time:

```bash
bash skills/project-lifecycle/scripts/coverage-scan.sh .
```

Its output is **leads**: it checks for the presence of artefacts (README, license,
CI, tests, lockfile, security policy, robots, migrations…), not for their quality.

---

## 4. Running a phase — the loop

```
1  ANNOUNCE   "Phase 3 — Architect. Goal, what you'll decide, what I'll ask."   (short)
2  ASK        only what changes the outcome; assume defaults for the rest and
              state the assumptions out loud
3  DO         load the specialist skills; produce the artefacts for this phase
4  SHOW       summarise decisions and trade-offs; get a yes before building on them
5  RECORD     update docs/project/PHASES.md and the coverage matrix; write ADRs
6  GATE       walk the exit gate; list any ❓; resolve, defer or mark N/A each
7  NEXT       name the next phase and what it will need from the user
```

Rules that keep it honest:

- **One phase at a time, visibly.** Say which phase you are in. The user should
  always know where they are and what is next.
- **Each phase ends in something tangible** — a document, a running thing, a decision
  record. "We discussed it" is not an artefact.
- **Boring and reversible.** Follow the suite's stance: a modular monolith on a
  managed platform beats microservices without a reason. Do not let a beginner's
  enthusiasm or an expert's résumé add complexity the product does not need.
- **Scope is the first thing to cut, never the bar.** If time is short, cut features.
  Never cut the security baseline, the tests on the core transaction, the backup, the
  deletion path or the accessibility basics, and say so plainly.
- **Say when to stop and fix.** An open P0 at the Harden gate blocks Release.
- **Take the user's decisions, give your recommendation.** Present at most three
  options, recommend one, then do what they choose with the assumption stated.
- **No fabrication.** Frameworks, versions, prices, limits and policies change: write
  "check the current documentation", never a number from memory.

---

## 5. The state file

Create `docs/project/PHASES.md` from `templates/phase-plan.md` in phase 0. It holds:
the brief, project type, experience mode, the phase checklist with dates, the coverage
matrix, the decision log (links to ADRs), open risks, and the deferred list. Update it
at every gate. It is the memory between sessions — a new person (or a new session)
reads it and knows exactly where the project stands.

```bash
bash skills/project-lifecycle/scripts/coverage-scan.sh .    # leads, read-only
```

---

## 6. Joining a project mid-way

If code already exists, do not restart at phase 0. Run the scan, infer the phase the
project is *really* in (usually 5), then fill the matrix **backwards**: every row from
phases 0–4 is either evidenced or a gap. Present the gaps ordered by risk, then work
the open rows. For a full review use `project-audit`; this skill produces the plan to
close what it finds.

---

## 7. What goes wrong

- **Starting at the stack.** "Which framework?" before "who is it for and what is the
  one thing it must do?" produces well-built wrong products.
- **Treating the gate as paperwork.** The value is the *question*, not the tick. A
  row marked ✅ with no evidence is ❓.
- **Everything is "later".** A deferred list with no owners and no dates is a wish
  list. Cap deferrals; revisit them at the next gate.
- **Skipping design because "it's just an MVP".** Unstated flows, missing empty
  states and inaccessible forms are the costliest rework.
- **Hardening in the last week.** Security, privacy, accessibility and SEO are built
  into phases 2–5 and *verified* in 6, not invented in 6.
- **Teaching nothing.** For a guided user, delivering a finished repo they cannot
  explain is a failure even if it works. Explain the expensive choices.
- **Lecturing an expert.** For an expert, restating basics is noise. Show the gate,
  the gaps and the decisions that need them.
- **Promising perfection.** Say what was checked and what was not.

---

## 8. Report format at a gate

```markdown
## Gate review — Phase 3 · Architect
**Verdict**   PASS | PASS WITH DEFERRALS | BLOCKED
**Evidence**  ADR-001 stack · ADR-002 data model · docs/api/openapi.yaml · docs/threat-model.md
**Matrix**    33 rows: 24 ✅ · 6 ➖ · 3 ⏳ · 0 ❓
**Deferred**  Load testing — owner: Ana — by phase 6 — risk: unknown capacity limit
**Blockers**  none
**Next**      Phase 4 · Foundation — I will need: hosting account, domain, repo owner
**What I could not verify**   <anything inferred rather than seen>
```

---

## References, templates and scripts

- `references/phases.md` — each phase in depth, entry/exit gates, deliverables, mapping to `project-blueprint`
- `references/coverage-matrix.md` — every domain: the question, what "done" is, evidence, owning skill
- `references/hidden-requirements.md` — what projects most often forget, grouped
- `references/project-types.md` — playbooks for web app, site, e-commerce, API, mobile, desktop, CLI/library, bot, data/AI, game, extension, internal tool
- `references/experience-levels.md` — guided, standard and expert: how the tone changes and the bar does not
- `templates/phase-plan.md` · `templates/coverage-matrix.md` · `templates/definition-of-done.md` · `templates/project-brief.md`
- `scripts/coverage-scan.sh` / `scripts/coverage-scan.ps1` — read-only baseline of present and missing artefacts
- Related: `project-blueprint` (technical build order), `release-readiness`, `project-audit`, `senior-engineer`
