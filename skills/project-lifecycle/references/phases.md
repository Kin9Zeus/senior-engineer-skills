# The nine phases in depth

Each phase: **purpose → activities → deliverables → questions to ask → exit gate →
what people skip.** Effort is relative, not a schedule: a weekend project does the
same phases in an afternoon each, at smaller depth. Depth scales with risk (money,
personal data, safety, public exposure), not with the size of the team.

---

## Phase 0 · Frame

**Purpose.** Agree on what is being built before anyone chooses a tool.

**Activities**
- Capture the idea in five lines: what it is, who it serves, the core transaction,
  the data it will hold, the constraint that dominates (time, money, skills, law).
- Name the project type (`project-types.md`) and the experience mode
  (`experience-levels.md`).
- Create `docs/project/PHASES.md` from `templates/phase-plan.md`.

**Deliverable.** `templates/project-brief.md`, confirmed by the user.

**Ask.** Who is it for? What happens if it does not exist? What is the single thing it
must do well? Is there a deadline that is real (an event, a contract) or a wish? What
is the budget for hosting and services? Who else is involved?

**Gate.** Brief confirmed in writing. Type and level recorded.

**Skipped:** the *why*. Without it, scope has no spine.

---

## Phase 1 · Discover & define

**Purpose.** Replace assumptions with knowledge about users, problem and scope.

**Activities** (`product-discovery`): problem statement, user segments and jobs to be
done, a short competitive scan, riskiest assumptions and the cheapest test of each,
functional and **non-functional** requirements, MoSCoW, the MVP cut, user stories with
acceptance criteria, success metrics, risks and legal flags.

**Deliverable.** `product-discovery/templates/prd.md` — one document the whole team can
read in ten minutes.

**Ask.** What is the first thing a user does and what do they get? What would make you
call this a failure after three months? What data do you collect and why? Any
regulated domain (health, finance, children, payments)? Which devices and browsers?
Which languages?

**Gate.** PRD with a ranked MVP, NFRs with numbers where possible, metrics, top five
risks, legal flags identified.

**Skipped:** non-functional requirements and "who is *not* the user".

---

## Phase 2 · Design the experience

**Purpose.** Decide behaviour and appearance on paper before building them.

**Activities** (`ux-ui-design`): information architecture, user flows for each core
journey, low-fidelity wireframes, **every state** of every screen (empty, loading,
error, partial, offline, no-permission), content and microcopy, a small design system
(tokens, components), responsive behaviour, and the accessibility plan
(`accessibility-audit`).

**Deliverable.** `ux-ui-design/templates/ux-brief.md` plus a screen spec per key screen.

**Ask.** What does a first-time user see? What happens when it fails? Who uses it on a
phone? Who needs it accessible? What is the tone of the brand?

**Gate.** Flows cover the PRD's must-haves; screen states specified; tokens defined;
contrast and keyboard path planned.

**Skipped:** error and empty states, and anything for the person who is not the happy
path.

---

## Phase 3 · Architect

**Purpose.** Make the few expensive decisions once, in writing.

**Activities** (`project-blueprint`, `database-engineering`, `api-contracts`): stack
choice with reasons, data model with constraints, tenancy and personal-data tagging,
API contract, auth strategy, hosting, a 30-minute threat model
(`security-hardening/references/threat-modelling.md`), and the first scaling
bottleneck. One ADR per one-way door (`project-blueprint/templates/adr.md`).

**Deliverable.** ADRs, schema/ERD, OpenAPI or equivalent, `docs/threat-model.md`.

**Ask.** What does the team already know? How many users in year one? Which data is
personal or financial? What must integrate? Where must it be hosted (laws, clients)?

**Gate.** ADRs for stack, data, auth, hosting; schema reviewed; API contract written;
threat model with a control and a test per threat.

**Skipped:** tenancy and deletion in the data model; the threat model.

---

## Phase 4 · Foundation

**Purpose.** A deployable, safe skeleton, so every feature inherits quality.

**Activities:** repository hygiene and GitHub setup (`git-github-workflow`); toolchain,
linters, strict types; validated config and secrets handling; database and first
migration; authentication and a deny-by-default authorisation layer; **one complete
vertical slice** (route → validation → authorisation → domain → persistence → response
→ log → test); CI that blocks merge; logging, error tracking and a health endpoint;
a **deploy to staging with rollback**.

**Deliverable.** A repo that a stranger can clone, run in one command and see the slice
working in a real environment.

**Ask.** Who owns the accounts (hosting, domain, repo, email provider)? Where do
secrets live? Who can deploy?

**Gate.** CI green on `main`; branch protection/ruleset on; secrets scan clean;
`.env.example` complete; slice deployed to staging; README gets a newcomer running in
15 minutes.

**Skipped:** deploying early; rollback; the `.env.example`.

---

## Phase 5 · Build in slices

**Purpose.** Deliver value in thin, finished increments that keep the bar.

**Activities** (`backend-engineering`, `frontend-engineering`, `testing-strategy`): per
slice — acceptance criteria → tests first for the rule → backend → frontend with all
states → accessibility check → review → merge → deploy to staging → demo. Keep the PR
small. Record any new decision as an ADR.

**Deliverable.** Merged, deployed slices, each meeting `templates/definition-of-done.md`.

**Ask (each slice).** What is the acceptance test? What can go wrong? What data does it
touch? Who is allowed? What does the user see while waiting, and on failure?

**Gate (per slice).** Definition of done; tests green; no new secret; docs and
changelog updated.

**Skipped:** the failure path and the permission check on the *other* user's data.

---

## Phase 6 · Harden

**Purpose.** Close the cross-cutting gaps that no single feature closes.

**Activities:** full `security-hardening` pass (and `pentest-methodology` with written
authorisation for risky systems); `privacy-compliance` (inventory, policy, consent,
deletion/export); `accessibility-audit` (keyboard, screen reader, contrast);
`performance-engineering` (Core Web Vitals, p95 latency, load test); **SEO and GEO**
(`web-presence-audit`); `database-engineering` review (indexes, backups restored);
dependency and licence audit; `project-audit --quick`.

**Deliverable.** An audit/scorecard with no open P0/P1 and a deferred list with owners.

**Gate.** Scorecard meets the bar the user set (default ≥ 80/100 with no domain < 6);
restore drill done; privacy pack live; a11y checked with a real assistive tool.

**Skipped:** the restore drill; the privacy pack; screen-reader testing.

---

## Phase 7 · Release

**Purpose.** Launch with a way back.

**Activities** (`release-readiness`): go/no-go gate with an explicit verdict, rollback
rehearsed, runbook for the three likeliest failures, monitoring and one alert that pages
a human, support channel and response-time promise, launch communication, post-launch
watch plan.

**Deliverable.** `release-readiness/templates/go-no-go.md` signed off.

**Gate.** GO with named accepted risks, or NO GO with named blockers.

**Skipped:** the rollback rehearsal and who is on call the first week.

---

## Phase 8 · Operate & evolve

**Purpose.** Keep it healthy and let real data drive the roadmap.

**Activities:** SLOs and error budgets; incident process (`security-incident-response`);
dependency updates on a cadence; quarterly `project-audit`; analytics reviewed against
the PRD's metrics; user feedback triaged; cost reviewed; docs and ADRs kept current;
deprecations announced; backups restored on a schedule; credentials rotated on a
schedule.

**Deliverable.** An operations calendar (weekly / monthly / quarterly) in `docs/`.

**Gate (recurring).** The calendar ran; findings feed the backlog.

**Skipped:** everything — "launched" feels like "done". It is the start of the costs.

---

## Mapping to `project-blueprint`

`project-blueprint` is the technical build order; this skill gates it.

| `project-blueprint` phase | Lifecycle phase |
|---|---|
| 1 Understand | 0 Frame, 1 Discover |
| 2 Stack | 3 Architect |
| 3 Data model | 3 Architect |
| 4 Security baseline | 4 Foundation (threat model in 3) |
| 5 Scaffold | 4 Foundation |
| 6 Public surface | planned in 2, built in 5, verified in 6 |
| 7 Legal & trust | identified in 1, built in 5, verified in 6 |
| 8 Prove it works | continuous in 5, gated in 6 |
| 9 Document | continuous 4–8 |
