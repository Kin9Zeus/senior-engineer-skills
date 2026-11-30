# Metrics and analytics — measure value, respect people

Decide what success means before building, so the events exist on day one. Measure
what users *do*, with the least personal data that answers the question.

---

## 1 · Choose a small set

| Role | Description | Example |
|---|---|---|
| **Primary** | Moves only when users get the value | Weekly teams that complete a booking |
| **Supporting (2–3)** | Explain the primary | Activation rate; time-to-first-value; retention at week 4 |
| **Guardrails** | Must not get worse | Error rate; page speed; support tickets; refunds; unsubscribe rate |

Avoid vanity metrics (total sign-ups, page views, followers) as success measures.

## 2 · A metric definition card

```
Name            Activation rate
Question        Do new users reach the core value quickly?
Formula         users completing [core action] within 7 days ÷ users who signed up
Source          events: signup_completed, booking_created
Segments        acquisition channel, plan, device
Target          ≥ 40 % by month 3          Review: monthly
Owner           ___                        Data quality check: ___
```

## 3 · Funnels and the metric tree

Break the primary into drivers: *Acquisition → Activation → Retention → Revenue →
Referral.* For each stage name one number and the lever that moves it. The weakest
stage is the next thing to work on; improving the others first is wasted effort.

## 4 · The event plan (tracking plan)

Write it before instrumenting. One table, kept in the repo (`docs/analytics.md`):

| Event | When it fires | Properties | Personal data? | Consent needed? | Owner |
|---|---|---|---|---|---|
| `signup_completed` | Account created | `method`, `plan` | No (id is pseudonymous) | Depends on tool/region | |

Rules:
- **Name consistently** (object_action, past tense, snake_case) and version the plan.
- **Properties are bounded** — enumerations, not free text; **never** put names, emails,
  message bodies, tokens or health/financial details in events.
- Fire **server-side** for money and security events (they cannot be blocked or forged
  by the client); client-side for UI interaction.
- Test events in CI or a staging dashboard; broken tracking is silent.
- Keep a **data dictionary** so numbers mean the same thing to everyone.

## 5 · Privacy-aware analytics

- Collect the **minimum** needed for the decision; prefer aggregate over individual.
- **Consent and law.** Whether analytics needs consent depends on the tool, the data and
  the jurisdiction — decide with `privacy-compliance` and, where needed, counsel.
  Scripts that require consent must not load before it is given.
- Prefer analytics that avoid cross-site identifiers and personal data, or that can be
  configured to; check each tool's current documentation and data-processing terms.
- Name every analytics processor in the privacy policy; honour opt-out and deletion.
- Respect "Do Not Track"/Global Privacy Control signals where the law or your policy
  requires; check current requirements.
- Don't build shadow profiles; don't join datasets to re-identify people.
- Retention limits on raw events; aggregate then delete.

## 6 · Experiments

When you have enough traffic to learn from:
- One hypothesis: *"Because [evidence], changing [X] will improve [metric] for [segment]."*
- Decide the **primary metric, sample size and stopping rule beforehand**; do not peek and
  stop on the first good number.
- Run long enough to cover weekly cycles; watch guardrails.
- Small products rarely have the traffic for A/B tests — use qualitative evidence
  (session notes, interviews) instead of pretending significance.
- Roll out behind a **feature flag** with an owner and a removal date.

## 7 · Qualitative signals

Support tickets, sales calls, reviews, search queries on your own site, rage-clicks,
cancellation reasons. Tag and count them monthly; they tell you *why* the numbers moved.

## 8 · Reviews and decisions

- A fixed **cadence** (weekly health, monthly business, quarterly strategy).
- Every review ends in a decision or an explicit "no change, because…".
- Compare against the PRD's targets; if a target was wrong, change it deliberately and
  log why.
- Feed findings into the backlog and the coverage matrix (S3, P3).

## 9 · Operational metrics (not product analytics)

Latency, error rate, saturation, queue depth, cost — live in `observability-slo`.
Do not mix them: product analytics answers "is it valuable?", observability answers
"is it working?". Both go on a dashboard someone looks at.
