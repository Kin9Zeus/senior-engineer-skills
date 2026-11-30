---
description: Product discovery and requirements — problem statement, users and jobs to be done, riskiest assumptions, MVP scope, functional and non-functional requirements, user stories, success metrics and risks, ending in a PRD.
argument-hint: "[your idea or product, in a sentence]"
---

# Product Discovery

Idea: **$ARGUMENTS** (if empty, ask for it).

Load `product-discovery`. This is phase 1 of `project-lifecycle`; if
`docs/project/PHASES.md` exists, update it afterwards.

## Do not start with features

Ask, one short batch at a time (assume and state defaults for the rest):

1. **The problem sentence** — *[Person] needs to [job] because [situation], but today
   [workaround], which costs them [cost].* If it cannot be completed, help find it.
2. **Who exactly — and who is not the user?** Where do you meet them?
3. **Evidence:** what is *known* (seen/measured), *believed*, *assumed*? Have you talked to
   five real users?
4. **The alternative** they use today (including spreadsheets and doing nothing).
5. **What would make this a success after three months — and a failure?**
6. **Constraints:** budget, time, skills, law, platform. Personal, payment, health or
   children's data?

## Then produce

- Jobs to be done and one primary segment (+ anti-persona)
- **Riskiest assumptions** ranked, each with the cheapest test and its pass threshold
  (interviews, smoke test, prototype walkthrough, concierge MVP, pre-sale, technical spike)
- **Scope:** MoSCoW against the core job → the MVP cut → an explicit **Won't (now)** list
- **Requirements:** user stories with acceptance criteria including **failure paths**, and
  **non-functional requirements with numbers** (performance, availability, scale, security,
  privacy, accessibility, compatibility, localisation, operability, compliance, cost)
- **Hidden requirements** raised proactively (`project-lifecycle/references/hidden-requirements.md`)
- **Success metrics** (one primary, supporting, guardrails) and an event plan that respects
  privacy and consent
- **Risks and legal flags** — flagged for a qualified professional, never decided here
- A **go / reshape / stop** recommendation

Write it to `docs/product/PRD.md` (`templates/prd.md`) with the user's go-ahead.

## Rules

Interviews and research are the user's own, with consenting people. Do not invent evidence,
market sizes or statistics. Stopping early is a successful discovery. Finish with
**Assumptions still untested** (ranked) and **What I could not verify**.
