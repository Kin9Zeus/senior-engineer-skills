# Screen states and content

The words and the "unhappy" states are the parts of the interface people remember. They
are also the parts most often missing at launch.

---

## 1 · The state matrix

For every screen and every data-bearing component, fill one row per state. If a state
cannot occur, write why.

| State | What the user sees | What they can do | Copy needed |
|---|---|---|---|
| **First-run empty** | Purpose + one clear action; optional example/sample data | Create the first item; import | Title, 1-line help, button label |
| **Empty after filter** | "No results for X" + active filters + how to clear | Clear filters; broaden search | Message + action |
| **Loading (initial)** | Skeleton matching final layout; no layout jump | Wait; cancel if long | — |
| **Loading (refresh)** | Existing data stays; subtle progress | Continue | — |
| **Loading (action)** | Button shows progress; prevents double-submit | Wait | Optional "Saving…" |
| **Slow (> a few seconds)** | Progress + "This is taking longer than usual" | Cancel / keep waiting | Message |
| **Partial** | What loaded + what failed, with retry for the failed part | Retry that part | Message |
| **Error — validation** | Field-level message + summary at top; input kept | Fix and resubmit | Per-field messages |
| **Error — network** | "Can't connect" + automatic retry/Retry; queued where possible | Retry; keep working offline if supported | Message |
| **Error — server** | Apologetic, specific if safe, reference id | Retry; contact support | Message + support link |
| **Error — not found** | Helpful 404 with search/nav/home | Go elsewhere | Message |
| **Error — forbidden** | Why + who can grant access | Request access | Message |
| **Expired session** | Return after sign-in to where they were; draft kept | Sign in | Message |
| **Success** | Calm confirmation with what happened and the next step | Continue; undo if possible | Message |
| **Disabled control** | Visible; reason on hover/focus/helper text | See reason | Reason text |
| **Offline** | Banner; read-only or queued changes; sync status | Continue limited | Message |
| **Maintenance / read-only** | What is unavailable, until when | Wait | Message |
| **Extreme data** | Long text truncated with full view; 10 000 rows paged; zero/negative/huge numbers | — | — |

## 2 · Onboarding and first-run

- Goal: **time to first value** as short as possible. Ask only what you need *now*.
- Prefer **doing** to **reading**: guide the first real action; use progressive tips, not
  a 7-screen tour nobody finishes.
- Provide sample/demo data users can delete; a checklist for multi-step setup; a way to
  skip and return.
- Handle **returning** users (do not replay onboarding) and **invited** users (context:
  who invited you, what to do).
- Confirm email/account steps with clear status; resend with rate limit.

## 3 · Error messages — a formula

> **What happened** + **why (if useful)** + **what to do next**. No blame, no codes alone,
> no jargon.

| Weak | Better |
|---|---|
| "Error 500" | "We couldn't save your changes. Your work is safe on this page — try again, or contact support with reference 4F2A." |
| "Invalid input" | "Enter a date in the format DD/MM/YYYY." |
| "Access denied" | "You need the Editor role to change this. Ask an owner of this workspace to update your role." |
| "Password must meet requirements" | "Use at least 12 characters. Longer is better — a short phrase works." |

Rules: say it near the problem; keep the user's input; focus the first error field;
announce to assistive tech (`role="alert"`/live region); never reveal sensitive facts
("no account with that email" on login — use neutral wording to avoid enumeration);
log a reference id, not the personal data.

## 4 · Microcopy guidelines

- **Buttons** are verbs and outcomes: "Create invoice", "Save changes", "Delete project".
  Destructive buttons name what they destroy.
- **Confirmation dialogs** restate the action and its consequence; the safe button is
  the default; don't ask for confirmation of reversible actions — offer **Undo**.
- **Labels** are nouns, short, above the field; **helper text** explains format or why we
  ask (especially for personal data).
- **Placeholders** show an example, never replace a label.
- **Tooltips** supplement, never carry essentials.
- **Empty states** teach the value: what goes here, why it helps, one action.
- **Numbers, dates, currency, units** localised; relative dates ("2 days ago") with a
  full date on hover/focus.
- **Plurals and gender** handled with the i18n library's rules, not string concatenation.
- Consistent **terminology**: one word per concept (workspace, not workspace/team/org
  interchangeably). Keep a glossary.
- Plain language: short sentences, active voice, no idioms that do not translate.

## 5 · Email and system messages

Emails are UI: subject says the point; the first line says what happened and what to
do; one primary button plus a plain link fallback; readable in dark mode and without
images; sender name and reply-to that work; unsubscribe/preferences for non-transactional
mail; no secrets in the body (use short-lived links). Test in major clients.

## 6 · Notifications and permissions

Ask for permission **in context**, after explaining the benefit, not at launch; accept a
"no" gracefully and provide a path to enable later; let users choose channels and
frequency; batch and digest; never notify about things the user cannot act on.

## 7 · Destructive and irreversible actions

Prefer undo/soft delete with a recovery window; if truly irreversible, require typed
confirmation of the resource name, state the consequence, and log an audit entry. Offer
export before deleting an account.

## 8 · Localisation readiness

Externalise all strings; allow text expansion (30–50 % in some languages); support
right-to-left layouts with logical CSS properties; format via locale APIs; avoid text in
images; store time in UTC and show in the user's zone; test with pseudo-locales and with
the longest translation. If you are not localising now, record "i18n: deferred" in the
matrix and keep strings out of component logic so it is cheap later.

## 9 · Review checklist

- [ ] Every screen has its states filled in the matrix
- [ ] Every error has a fix-oriented message and a recovery path
- [ ] First-run teaches and offers one action; returning users skip it
- [ ] Destructive actions are undoable or explicitly confirmed
- [ ] All strings externalised; terminology consistent
- [ ] Emails reviewed in light and dark; no secrets inside
- [ ] Permission prompts are contextual
