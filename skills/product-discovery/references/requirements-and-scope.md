# Requirements and scope

How to turn a validated problem into a buildable, testable, honest scope.

---

## 1 · MoSCoW against the core job

| Class | Test | If missing at launch |
|---|---|---|
| **Must** | The core job cannot be completed, or the product is unsafe/illegal, without it | No launch |
| **Should** | Important; there is a manual workaround | Painful but survivable |
| **Could** | Nice; delight | Nobody notices |
| **Won't (now)** | Valid, explicitly postponed | Written down so it stops returning |

Rule of thumb: Musts ≤ ~60 % of capacity; the rest is buffer for the hidden work and
for being wrong. If everything is a Must, nothing was decided.

**Always-Must items regardless of the brief** (the "bar"): secure authentication and
authorisation if there are accounts; validation at the boundary; backups; error
handling; privacy basics for any personal data; accessibility basics; a way back from a
bad deploy.

## 2 · Slicing — the thinnest end-to-end path

Do **vertical** slices (a user can complete something real), never horizontal layers
("all the database first"). Ways to split a big story:

- By workflow step (create → edit → publish)
- By role (visitor, member, admin)
- By data variation (one payment method before three)
- By rule (basic pricing before discounts)
- By interface (web before mobile app)
- By quality attribute (works, then fast, then pretty — only if "works" is usable)
- **Happy path first, then the failure paths — but ship neither without the failure
  path for money and security.**

The **walking skeleton**: the thinnest slice that touches every layer — UI → API →
database → deploy — built first (phase 4). Every later slice thickens it.

## 3 · User stories and acceptance criteria

```
Story:        As a clinic admin, I want to send a reminder to patients 24 h before
              their appointment, so that fewer appointments are missed.
Priority:     Must   Slice: MVP-3   Owner: ___
Acceptance:
  Given an appointment tomorrow at 10:00 and a patient with consent for messages
  When  the reminder job runs at 10:00 today
  Then  one message is sent, logged with the appointment id, and not sent twice
  Given a patient without consent         Then no message is sent
  Given the provider returns an error     Then it retries with backoff and alerts after N failures
  Given the appointment is cancelled      Then the pending reminder is cancelled
Non-functional: p95 job latency ≤ ?; no personal data in logs.
Out of scope:  SMS fallback (later).
```

Checklist for every story: valid *Given* states; **a failure path**; permission rule;
what is logged; what is shown; idempotency if retried; analytics event; copy for the
empty and error states.

## 4 · Non-functional requirements catalogue

Walk every row with the user; record a number or "N/A + reason".

**Performance:** page load (LCP/INP/CLS targets), API latency percentiles, throughput,
job completion time, payload sizes. **Capacity:** users, concurrent users, records,
storage growth, peak vs average. **Availability and recovery:** uptime target, RPO
(how much data you can lose) and RTO (how long you can be down), maintenance windows.
**Security:** authentication strength, roles, data classification, encryption, audit
trail, session length, abuse limits. **Privacy:** data categories, purposes, retention,
processors, regions, rights fulfilment time, consent. **Accessibility:** target
standard (WCAG 2.2 AA), assistive tech supported. **Compatibility:** browsers, OS,
devices, screen sizes, offline. **Localisation:** languages, scripts, direction,
currency, units, formats, time zones. **Maintainability:** test coverage policy,
documentation, ADRs, dependency policy. **Operability:** logging, monitoring, alerting,
runbooks, on-call, deploy frequency, rollback time. **Compliance:** sector rules,
payments standards, accessibility law, consumer law (flag to counsel). **Cost:**
monthly ceiling, per-user cost target, alerts. **Sustainability:** page weight, image
and video policy, caching.

## 5 · Estimation — honest ranges

- Estimate in **ranges** (3–6 days), state the confidence, list the unknowns.
- Add the hidden work explicitly: auth, email, admin, states, migrations, CI,
  deployment, docs, legal pages, accessibility, review and rework (30–50 % is normal).
- Estimate **slices** not the whole; re-estimate after the walking skeleton — it is
  the first real data.
- Never convert an estimate into a promise without a buffer. Track actuals to learn.

## 6 · Risks register

| Risk | Type | Likelihood | Impact | Mitigation | Owner | Review |
|---|---|---|---|---|---|---|
| Messaging platform changes policy | external | M | H | Abstract provider; confirm policy before build | | |
| Single developer unavailable | people | M | H | Docs, ADRs, access shared | | |
| Users won't pay | desirability | M | H | Pre-sale test in phase 1 | | |
| Regulated data | legal | ? | H | Counsel review in phase 1 | | |

Rank, mitigate the top five, review at every gate.

## 7 · Traceability

Keep one thread from need to proof: **problem → job → requirement → story → acceptance
criterion → test → metric.** When a test fails or a metric misses, you can trace to the
requirement and the assumption behind it. Put IDs in the PRD and reference them in PRs.

## 8 · Change control

Scope will change. Do it deliberately: every change names what it replaces or what is
deferred, updates the PRD and the coverage matrix, and re-estimates. A request that
adds a Must without removing something is a decision to move the date or the budget —
state it.
