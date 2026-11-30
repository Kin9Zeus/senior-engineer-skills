# User story — {{ID}} {{title}}

| | |
|---|---|
| **Priority** | Must · Should · Could |
| **Slice / milestone** | |
| **Owner** | |
| **Job served** | When __, I want to __, so I can __ |
| **Metric moved** | |

## Story

As a **[role]**, I want **[capability]**, so that **[outcome]**.

## Acceptance criteria

Each criterion is testable without interpretation.

- **Given** [context] **When** [action] **Then** [observable result]
- **Given** [invalid input] **When** [action] **Then** [clear error; nothing lost]
- **Given** [user without permission] **When** [action] **Then** [denied, no data leaked]
- **Given** [dependency fails / timeout] **When** [action] **Then** [graceful behaviour, retry or message]

## Rules and data

- **Who may do this** (role, ownership, tenant):
- **Data created/changed** (personal data? retention?):
- **Idempotency** (what if it is retried or double-clicked?):
- **Logging / audit** (what is recorded, what must not be):
- **Events** (analytics, with consent where required):

## Experience

- States to design: empty · loading · error · partial · offline · no-permission
- Copy needed (labels, errors, emails):
- Accessibility notes (keyboard, focus, announcements):

## Non-functional notes

Performance · security · compatibility specific to this story:

## Out of scope

-

## Definition of done

Use `project-lifecycle/templates/definition-of-done.md` (per slice).

## Test mapping

| Criterion | Test (unit / integration / E2E) | Location |
|---|---|---|
| | | |
