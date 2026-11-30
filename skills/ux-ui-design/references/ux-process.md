# UX process — research-lite to handoff

A small team's version of the UX process: enough rigour to avoid the expensive
mistakes, small enough to finish.

---

## 1 · Frame from the PRD

Pull from `product-discovery`: the primary user, their job, devices, context of use
(noisy office, one hand on a phone, low bandwidth), accessibility needs, languages and
brand tone. Write the three **design goals** in plain words (e.g. "fast to scan",
"calm under stress", "no training needed") and the **design anti-goals**. Every later
decision is checked against them.

## 2 · Information architecture

1. **Inventory** objects and actions (nouns and verbs of the product).
2. **Group** by the user's mental model. If unsure, run a *card sort*: give 5–8 users
   cards with the object names and let them group and label them.
3. **Label** in user language; test ambiguous labels with a *tree test* (can people find
   X in the proposed menu?).
4. **Navigation model** — top bar, side nav, tabs, bottom tabs (mobile), search, command
   palette. One primary pattern; keep it stable across screens.
5. **URL/route structure** — human-readable, stable, one concept per level; it is part of
   the IA and of SEO.
6. **Output:** sitemap diagram and navigation spec.

## 3 · User flows

Notation can be anything legible. For each core journey:

```
[Entry] → (step) → <decision> → (step) → [Success]
                      └─ failure → (message + recovery) → back to step
```

- Mark every **point of friction**: required fields, account walls, confirmations, waits.
- **Account wall late.** Let people see value before signing up where the product allows.
- **Onboarding is a flow:** first-run goal, shortest path to first value, what to defer.
- **Recovery flows** are core: forgot password, expired link, payment failed, session
  timeout, deleted by mistake.
- **Edge journeys:** invited user, switching accounts, returning after months, joining a
  team, leaving, deleting.

## 4 · Wireframes

Low-fidelity (boxes and labels) so that people critique structure, not colour.

- Start with the **content hierarchy**: what must be seen first, second, third.
- Draw mobile first, then widen; place the primary action within thumb reach.
- Annotate behaviour that cannot be seen (validation, loading, permissions).
- Use real content, not "Lorem ipsum" — length changes everything.
- Review wireframes with a real user before any visual design.

## 5 · Usability heuristics — a one-hour expert review

The ten classic heuristics, applied to each screen:

1. **Visibility of system status** — feedback within a moment; progress for long tasks.
2. **Match between system and real world** — user language, familiar concepts.
3. **User control and freedom** — undo, cancel, back; clear exits.
4. **Consistency and standards** — same words and patterns; follow platform conventions.
5. **Error prevention** — constraints, confirmations for destructive actions, good defaults.
6. **Recognition rather than recall** — visible options, recent items, examples.
7. **Flexibility and efficiency** — shortcuts for experts, sensible bulk actions.
8. **Aesthetic and minimalist design** — every extra element competes with the
   important ones.
9. **Help users recognise, diagnose, recover from errors** — plain-language messages,
   exact problem, a fix.
10. **Help and documentation** — findable, task-focused, short; ideally unneeded.

Log findings as: screen · heuristic · problem · severity (blocks task / slows task /
cosmetic) · proposed fix.

## 6 · Usability testing — five people, one hour each

1. **Recruit** 5 people from the target segment (not friends who want to be nice).
2. **Tasks** — 3–5 realistic goals phrased as scenarios, not instructions ("You need to
   send an invoice to a client who is late paying").
3. **Think-aloud.** Sit silently; do not help; note hesitations, wrong turns, quotes.
   If they ask "what do I do?", reply "what would you do if I were not here?"
4. **Measure** task success, time, errors, confidence (1–5).
5. **Synthesise** — a problem seen by 3 of 5 is a finding; fix the top few and retest.
6. **Consent and privacy:** explain what is recorded; store minimal data; delete
   recordings when done.

Test the prototype (clickable mock) *before* building, and the real thing again before
launch. Remote unmoderated tools can help; check their current privacy terms.

## 7 · Accessibility from the start

At wireframe stage plan: heading structure, landmark regions, reading and focus order,
keyboard path for every action, visible focus, target size, colour independence, error
identification, plain language, captions/transcripts for media, motion alternatives, zoom
to 400 % without loss (reflow). Implementation and testing: `accessibility-audit`.

## 8 · Prototypes

- Clickable prototype of the **core flow only** for testing.
- A coded prototype (real components, fake data) is often faster than a polished mock
  when the team codes — and tests real performance and responsiveness.
- Throw away prototypes that tested their question; do not let them become the product
  by accident.

## 9 · Design decisions log

Short entries in the UX brief: *decision · alternatives considered · why · evidence*.
When a stakeholder asks "why is it like this?", the answer is written down.

## 10 · Handoff and review

- Spec each screen (`templates/screen-spec.md`); name tokens and components, not hex and
  pixels.
- A **design QA** pass on the built screens against the spec — spacing, states,
  copy, keyboard, contrast — before merge.
- Keep the design source and the code's tokens in sync; changes go through one place.
