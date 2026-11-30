# Discovery workshop

A structured way to replace assumptions with evidence in days, not weeks. Solo
builders can run it alone with five conversations and a spreadsheet.

---

## 1 · The one-hour framing session

Fill these in with the owner, in order. Stop and probe anywhere the answer is vague.

1. **The problem sentence** — *[Person] needs to [job] because [situation], but today
   [workaround], which costs them [cost].*
2. **The user** — one real person you can name, their context, what they use today.
3. **The trigger** — what happens that makes them look for a solution *now*?
4. **The alternative** — spreadsheet, WhatsApp, a competitor, doing nothing. "No
   competitors" means no demand or no research.
5. **The promise** — in one line, what changes for the user?
6. **The first week** — what does a user do in the first session, and what makes them
   come back?
7. **The risk** — what single thing, if false, makes this not worth building?

## 2 · Interviews that produce evidence

Five to eight conversations with real target users beats any amount of desk research.

**Rules**
- Ask about **past behaviour**, not future intent. "Tell me about the last time you…"
  not "Would you use…?"
- Do not pitch. Do not describe your idea until the end, if at all.
- Listen for **workarounds** and **money/time already spent** — those are real demand.
- Ask permission to record; keep notes without personal identifiers.
- Compensate people's time where appropriate.

**Script (30 minutes)**
```
Context        "Walk me through your role and a typical week."
Last time      "Tell me about the last time you [did the job]. What happened first?"
Pain           "What was the hardest part? What did it cost — time, money, stress?"
Today          "What did you use? What do you like and dislike about it?"
Attempts       "Did you ever try something else? What happened?"
Importance     "How much does fixing this matter compared with your other problems?"
Commitment     "If something solved this, what would you need to see to switch?
                Would you try a rough version next week?"
Close          "Who else faces this? Could you introduce me?"
```

**Synthesis.** For each interview write: the job, the trigger, the workaround, the
cost, a surprising quote. Cluster across interviews. A theme appearing in ≥ 3 of 5 is
a finding; a theme in 1 is an anecdote.

## 3 · Jobs to be done

Format: *When [situation], I want to [motivation], so I can [outcome].*
Separate **functional** ("send an invoice"), **emotional** ("not feel like I forgot"),
and **social** ("look professional to clients") jobs. Features serve jobs; map each MVP
feature to the job it serves, and drop the ones that serve none.

## 4 · Competitive and alternative scan (two hours)

For 3–6 alternatives (including non-software ones):

| Alternative | Who uses it | What it does well | Where it fails the user | Price | Signals (reviews, complaints) |
|---|---|---|---|---|---|

Read the **negative reviews** — they are free interviews. Look for the gap you can
serve better for a specific segment; "better at everything" is not a position.
Use only public information; do not copy proprietary assets, text or code.

## 5 · Assumptions and cheap tests

List every assumption under four headings, then rank by **risk = how wrong could we be ×
how much it hurts if wrong**.

| Type | Question | Example |
|---|---|---|
| Desirability | Do they want it? | "Clinics will pay for reminders" |
| Viability | Can it earn/save enough? | "Willing to pay $20/month" |
| Feasibility | Can we build it? | "WhatsApp API allows our flow" (check current policy) |
| Usability | Can they use it? | "First-time user can book in 2 minutes" |

**Cheapest tests, in order of cost**
1. Five more conversations targeted at the assumption
2. **Smoke test** — landing page with the promise and a waitlist / pre-order button;
   measure sign-ups from a defined audience (mind privacy rules and consent)
3. **Prototype walkthrough** — clickable mock, five users, watch where they hesitate
4. **Concierge MVP** — deliver the result manually behind a simple front
5. **Wizard of Oz** — looks automated, a human does the work
6. **Pre-sale or letter of intent** — the strongest signal short of usage
7. **Technical spike** — a day to prove the risky integration works

Define the **pass/fail threshold before** running the test ("≥ 4 of 5 complete the task
unaided"), write the result down, and decide.

## 6 · Personas — only as useful as their evidence

Keep them short and grounded in interviews: name/role, context, goal, top frustrations,
current tools, a real quote. Add **anti-persona**: who the product is not for. Avoid
invented demographics.

## 7 · Journey and opportunity map

Draw the user's journey *today* in 5–8 steps; mark pain points and workarounds; circle
the one or two steps where the product removes the most pain. That is the core flow
for the MVP and the input to `ux-ui-design`.

## 8 · Outputs of the workshop

- Problem sentence, jobs, one primary segment (+ anti-persona)
- Evidence log: known / believed / assumed
- Ranked assumptions with the next test and its pass threshold
- Competitor/alternative table and the chosen position
- Journey map with the target moments
- A go / reshape / stop recommendation

Put them in the PRD (`templates/prd.md`).
