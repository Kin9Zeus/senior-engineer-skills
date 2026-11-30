---
name: product-discovery
description: Product discovery and requirements before any code — problem statement, users and jobs to be done, competitive scan, riskiest assumptions, functional and non-functional requirements, MoSCoW and MVP slicing, user stories with acceptance criteria, success metrics, analytics plan and risks, ending in a one-document PRD. Use when the user says "I have an idea", "what should the MVP include", "write requirements", "user stories", "PRD", "scope", "is this worth building", "who is this for", "what features do I need", "prioritise features", "acceptance criteria", "success metrics", "KPIs", "validate my idea", "tengo una idea", "requisitos", "alcance del MVP", "historias de usuario"; when a project starts with a vague brief; and in phase 1 of any new project. By Devleck.
license: MIT
---

# Product Discovery

The most expensive code is code that solves the wrong problem well. Discovery is the
cheapest phase of the project and the one most often skipped, because it feels like
not-working. It is where scope gets a spine and where the requirements nobody
mentioned come out.

**Scope:** the user's own product. Interviews and research the user runs themselves,
with real people who consent. This skill does not scrape or contact individuals.

**What it produces:** `templates/prd.md` — a PRD short enough to read in ten minutes —
plus the user stories (`templates/user-story.md`) for the first slices. It feeds
`ux-ui-design` (phase 2) and `project-blueprint` (phase 3).

---

## The order of work

```
 1  PROBLEM       who hurts, how often, what they do today, what it costs them
 2  USERS         segments and jobs to be done — and who is NOT the user
 3  EVIDENCE      what do we actually know vs assume? interview, observe, scan
 4  ASSUMPTIONS   list them; rank by risk; design the cheapest test for the riskiest
 5  SCOPE         MoSCoW → the MVP cut → explicitly out-of-scope
 6  REQUIREMENTS  functional (stories + acceptance) and NON-functional (with numbers)
 7  SUCCESS       metrics, targets, the events that measure them (privacy-aware)
 8  RISKS         product, technical, legal, dependency, adoption
 9  DECIDE        go / reshape / stop — and write the PRD
```

Steps 1–3 are short for a clear brief and are the whole job for a vague one. Do not
skip step 3 by asserting what users want.

---

## 1. Problem and users

State the problem **without naming a solution**:

> *[Person] needs to [job] because [situation], but today [current workaround], which
> costs them [time / money / risk / frustration].*

If the user cannot complete that sentence, the project is not ready to design. Help
them find the sentence by asking: *Who did you last see struggle with this? What did
they do? What did it cost?*

**Jobs to be done.** For each user segment, the job in the form *"When [situation], I
want to [motivation], so I can [outcome]."* Features are answers to jobs; a feature
with no job is decoration.

**Name the non-user.** "Everyone" is not a segment. Name who this is **not** for —
it prevents scope creep and sharpens the design.

Full interview script, competitive scan and assumption tests:
`references/discovery-workshop.md`.

## 2. Evidence before opinions

Separate three layers and label every claim:

| Label | Means | Example |
|---|---|---|
| **Known** | Observed or measured | "5 of 6 interviewees use spreadsheets for this" |
| **Believed** | Reasoned but untested | "Small clinics will pay monthly" |
| **Assumed** | Taken for granted | "Users have a smartphone" |

Make the riskiest **Believed/Assumed** items the first things you test. A landing page
with a waitlist, a prototype walked through with five users, a manual "concierge"
version, or a pre-sale all cost days and can kill a bad idea cheaply.

## 3. Scope — cut, don't stretch

1. List every candidate feature.
2. Mark each **Must / Should / Could / Won't (now)** against the *core job*, not against
   enthusiasm.
3. The **MVP** is the smallest set that lets a real user complete the core job end to
   end and tells you if the idea works. If you can remove it and the loop still works,
   it is not MVP.
4. Write the **Won't (now)** list explicitly — it is the main defence against creep.
5. Estimate honestly: ranges, not points; add the "hidden" work from
   `project-lifecycle/references/hidden-requirements.md` (auth, email, admin, backups,
   legal pages, states) — they routinely double the estimate.

**Cut scope, never the bar.** Under pressure drop features. Do not drop the security
baseline, tests on the core transaction, backups or accessibility basics.

## 4. Requirements that are not features

**Non-functional requirements (NFRs)** are where unspoken expectations live. Capture each
with a **number** where possible and a way to check it:

| Area | Ask | Example of a checkable NFR |
|---|---|---|
| Performance | How fast is fast enough? | LCP ≤ 2.5 s on mid-range mobile; API p95 ≤ 300 ms |
| Availability | What downtime hurts? | 99.9 % monthly; planned maintenance windows announced |
| Scale | How many users/records in year one? | 5 000 users, 2 M rows; design headroom 10× |
| Security | Who must not see what? | No cross-tenant reads (tested); MFA for admins |
| Privacy | What personal data, where, how long? | Export and delete within 30 days; no analytics before consent |
| Accessibility | Who must be able to use it? | WCAG 2.2 AA on all flows |
| Compatibility | Which devices, browsers, OS? | Last two major versions of evergreen browsers; iOS/Android minimum per policy |
| Localisation | Languages, currency, time zones? | EN/ES, currency per account, UTC storage |
| Operability | Who runs it? | One alert pages on-call; restore tested quarterly |
| Compliance | Regulated domain? | Flag to counsel in phase 1 |
| Cost | Monthly ceiling? | Infra + APIs ≤ $X, with budget alerts |

Numbers are a starting point: choose them with the user, write them down, and revisit
after measuring.

## 5. Stories and acceptance

Write the first slices as stories (`templates/user-story.md`):

```
As a [role], I want [capability], so that [outcome].

Acceptance criteria
  Given [context]  When [action]  Then [observable result]
  Given [failure]  When [action]  Then [helpful behaviour, nothing lost]
```

Rules: one outcome per story; at least one **failure-path** criterion; testable
without interpretation; sized to finish in a few days. Acceptance criteria become the
tests (`testing-strategy`) — if you cannot test it, rewrite it.

## 6. Success metrics

Choose **one primary metric** that moves only when users get the value (activation,
task completion, weekly active teams doing X), and two or three supporting ones plus
**guardrails** (error rate, support load, refund rate). Define each: formula, source,
target, review date. Vanity metrics (page views, sign-ups alone) are not success.

Plan the events needed to measure them — and the privacy rules around them. See
`references/metrics-and-analytics.md`.

## 7. Risks and legal flags

For each risk: likelihood, impact, mitigation, owner. Always scan for: regulated data
(health, finance, children), payments, user-generated content, AI features, third-party
dependence, single-person bus factor, platform policy changes, accessibility law,
intellectual property of assets and code. **Flag — do not decide.** Legal questions go
to a qualified professional; this skill is not legal advice.

## 8. The decision

End discovery with one of three, written in the PRD:

- **Go** — scope, metrics and risks are acceptable; proceed to design.
- **Reshape** — a different segment, smaller first slice or different channel.
- **Stop** — the evidence says no. Stopping early is a successful discovery.

---

## What people get wrong

- **Solution first.** "I want an app that…" before the problem is stated.
- **Asking friends.** Polite agreement is not evidence; watch behaviour and ask for
  commitment (time, money, data) rather than opinions.
- **Features as scope.** Listing screens instead of jobs and outcomes.
- **No "won't".** An MVP with no explicit exclusions grows daily.
- **NFRs forgotten**, discovered later as "it's slow", "it's not accessible", "we can't
  store this".
- **Metrics invented after launch.** Pick them now so the event plan is built in.
- **Over-researching.** For a small, reversible product, a day of discovery is enough;
  depth scales with cost of being wrong.
- **Deciding legal questions yourself.**

## Report format

Use the PRD template. Close with: **Assumptions still untested** (ranked) and **What I
could not verify**.

---

## References and templates

- `references/discovery-workshop.md` — interview script, JTBD, competitive scan, assumption tests, concierge/smoke tests
- `references/requirements-and-scope.md` — MoSCoW, MVP slicing, NFR catalogue, story splitting, estimation, risks
- `references/metrics-and-analytics.md` — metrics trees, event plan, privacy-aware analytics, experiments
- `templates/prd.md` · `templates/user-story.md`
- Related: `project-lifecycle`, `ux-ui-design`, `project-blueprint`, `privacy-compliance`, `testing-strategy`
