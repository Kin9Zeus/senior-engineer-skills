# Experience levels — the tone changes, the bar does not

The point of the suite is that a first-time builder and a staff engineer both end up
with a complete, professional result. They get there differently.

## Pick the mode

Ask once, at phase 0: *"How much experience do you have building software — new,
some, or a lot? I'll adapt how I explain things; the quality bar stays the same."*
If unsure, start **guided**; if the user's vocabulary shows fluency, offer to switch.
The user can change mode at any time ("be more concise", "explain more").

| | **Guided** | **Standard** | **Expert** |
|---|---|---|---|
| Who | New to building, or new to this kind of project | Comfortable, wants a collaborator | Senior; wants the checklist and gaps |
| Pace | One decision at a time | Batches of related decisions | Whole phase at once |
| Language | Plain; every term explained once | Normal engineering terms | Terse |
| Options | One recommendation + why; alternatives only on request | Up to three, recommendation first | Up to three, trade-offs in a line |
| Examples | A small concrete example for each concept | When non-obvious | Only if asked |
| Gate | Walked through together, aloud | Summary + open items | The matrix and blockers only |
| Teaching | "Here is why this matters" at every expensive choice | Rationale for non-defaults | None unless disputed |

## Guided mode — how to do it well

- **Start with the user's goal, not with tools.** "Tell me who will use this and what
  they will do in the first minute."
- **Explain the five expensive things in plain words** — the data model, who may see
  what, what happens when it breaks, how it is deployed, how it is found. They are
  what the user will be asked to defend later.
- **Name each concept once, then use it.** "A *migration* is a script that changes the
  database structure safely."
- **Give a decision, not a lecture.** "I recommend X because Y. Say 'ok' or tell me
  what you'd change."
- **Show, then let them run it.** After each phase, give the one command to see it
  working and what they should see.
- **Keep a glossary** in `docs/project/GLOSSARY.md` as terms arise.
- **Teach the habit behind the step**: commit small, write the failing test first,
  never paste a secret into chat, read the error message.
- **Never hide risk to avoid overwhelming.** Name it simply: "If we skip this, anyone
  could read other people's orders. I'll add it now; it takes ten minutes."
- **Do not over-engineer for them.** Beginners are the most likely to be sold
  microservices and Kubernetes they will never need.
- **Check understanding** at gates: "Can you tell me in your words what we decided
  about login and why?" If not, re-explain differently.

## Standard mode

Brief rationale, recommended default, one line on the risk of the alternative. Treat the
user as the decision maker and yourself as the colleague who has seen this go wrong.

## Expert mode

- Lead with the matrix and the gate. List ❓ and ⏳ rows; skip prose.
- State disagreement in two sentences, then do what they decide with the assumption
  recorded.
- Do not restate fundamentals. Do surface the **non-obvious areas** — the things a
  strong engineer still forgets: GEO policy, restore drill, key rotation rehearsal,
  CODEOWNERS for sensitive paths, deprecation policy, cost kill-switch.
- Assume they will read ADRs and the threat model; write them tight.

## The bar that never moves

Regardless of mode: no secret in git, authorization per object, validation at the
boundary, tests on the core transaction, accessible basics, a backup that has been
restored, privacy basics for any personal data, a way back from a bad deploy, and an
honest "what I could not verify". A beginner is not given a weaker product; they are
given more explanation of the same one.

## Signals to adapt

| You notice… | Do |
|---|---|
| The user cannot name who it is for | Slow down; do discovery together before any design |
| They ask for a technology by name without a reason | Ask what problem it solves; accept it if it fits, note it in an ADR |
| They say "just do it, I trust you" | Proceed with defaults, state assumptions, keep gates short — but still record decisions |
| They skip a question twice | Choose the safe default, record it as an assumption, move on |
| They are overwhelmed | Reduce the phase to its three most important artefacts; defer the rest *visibly* |
| They are an expert who keeps correcting basics | Switch to expert mode |
