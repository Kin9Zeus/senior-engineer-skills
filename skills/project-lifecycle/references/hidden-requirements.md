# Hidden requirements — what projects forget until it hurts

People describe the happy path of the feature they imagine. These are the things
that are not in the brief and always turn out to be in the product. Raise the
relevant ones proactively; for each, the user answers *yes (we need it)*, *no (and
why)* or *later (owner, date)*.

> Items marked **(law)** can carry legal obligations that depend on the country and
> the data — ask a qualified professional; this list is a prompt, not advice.

---

## People and accounts
- How do people **sign up, log in, recover a forgotten password, change their email,
  and delete their account**? Is email verified?
- **Roles and permissions** — is there an admin? What can each role see and do? Who
  can see *another user's* data (it must be nobody by default)?
- **Invitations, teams, organisations** — can one person belong to several?
- **Session security** — logout everywhere, session expiry, device list.
- **Two-factor** for admins at least.
- What happens to a user's data when they leave, or when an admin is removed?
- **Abuse** — spam signups, fake accounts, brute-force logins, scraping.

## Messages and content
- **Transactional email** — welcome, receipts, reset links, alerts. Who sends it, with
  which domain? SPF/DKIM/DMARC set? What does it look like in a dark-mode client?
- Notifications — in-app, email, push, SMS; user preferences; unsubscribe **(law)**.
- User-generated content — moderation, reporting, takedown, profanity, image
  scanning, storage limits.
- **File uploads** — size and type limits, malware risk, where stored, who can read,
  how deleted, thumbnails.
- **Search** — is it needed; typo tolerance; permissions on results.
- **Import/export** — can users get their data out (CSV/JSON)? **(law in some regions)**

## Behaviour and states
- **Empty states, loading states, error states, offline, partial failure, timeouts.**
- **Pagination, sorting, filtering** on any list that can grow.
- **Undo, confirm-before-delete, drafts, autosave** where loss would hurt.
- **Time** — time zones, daylight saving, "today" for a user vs the server, recurring
  events, date formats.
- **Money** — currency, rounding, tax/VAT, invoices, refunds, failed payments,
  dunning, proration **(law)**.
- **Names and addresses** — not everyone has two names; addresses differ by country.
- **Numbers and units**, locale formats, right-to-left languages.
- **Concurrency** — two people editing the same thing; double-click submit.
- **Idempotency** — a retried request must not charge twice.
- **Soft vs hard delete**, audit trail, history.
- **Rate limits and quotas**, plans and limits per tier.

## Trust, legal and policy
- **Privacy policy, cookie consent, terms of service**, a way to contact the owner
  **(law)**.
- **Data location** and processors — where is data stored; who else sees it?
- **Age limits / children's data** **(law)**.
- **Payments** — use a payment provider; never handle raw card data; webhook
  verification **(law/standards)**.
- **Licences** of the code and assets you ship — fonts, images, icons, dependencies,
  AI-generated media.
- **Accessibility statement / compliance** where required **(law)**.
- **Regulated domains** — health, finance, education, legal: flag early.
- Content rights — who owns user content; DMCA/takedown contact.

## Visibility
- **Titles, descriptions, canonical URLs, sitemap, robots, 404, redirects** for moved
  pages.
- **Social preview image** and share metadata.
- **Structured data**; internal links; page speed.
- **Which crawlers may read it** — search engines, AI assistants (a deliberate choice).
- **Favicon, app icons, manifest**, brand assets in the right sizes.
- Analytics and conversion events (with consent).

## Operations
- **Backups** and a **restore** that has been tried; retention.
- **Monitoring and alerting**; who gets woken up; a status page or incident channel.
- **Environments** — local, staging, production; separate secrets; test data that is
  not production data.
- **Secrets** — where they live, how rotated, who has them.
- **Deploys and rollback**; migrations that can run without downtime.
- **Logs** — what is recorded, for how long, with personal data kept out.
- **Cost** — budget alerts on hosting and every metered API; kill-switch for runaway.
- **Domain, DNS, TLS certificates** — who owns them, expiry reminders, email DNS.
- **Support** — where users ask for help; response-time promise; canned answers.
- **Admin tooling** — a way to look up a user, fix data, refund, without a database
  shell in production.
- **Documentation** — README, runbook, architecture notes, onboarding.
- **Bus factor** — what happens if the only developer is unavailable for a month?
- **End of life** — how it is sunset, data returned, domain handled.

## Engineering hygiene
- Linting, formatting, strict types, pre-commit hooks, editor config.
- Dependency updates (grouped, automated), vulnerability alerts, licence policy.
- **Feature flags** with owners and expiry for risky releases.
- Seed data and a one-command local setup.
- Error boundaries and top-level crash handling; user-friendly 500 page.
- Health endpoint, graceful shutdown, timeouts and retries on every network call.
- **Security headers and CSP**; CORS as an allowlist; rate limits on auth.
- Test data cleanup; flaky-test policy; CI time budget.
- Performance budgets for the first view and for the slowest API call.
- Data migrations rehearsed on a production-sized copy.

## AI features (if any)
- What can the model read and do? Which keys, with what spend cap? What if it is
  fooled by text in a document? What if the provider is down or changes the model?
  (`ai-security`)
- Evaluation set, prompt/version management, cost per request, caching, fallback,
  human review of high-stakes outputs, disclosure to users.

---

## How to use this list in a session

1. After the brief, pick the sections that match the project type
   (`project-types.md`).
2. Ask in **batches of five**, in the user's language, with a recommended default
   each time ("most projects of this kind need X; shall I include it?").
3. Put every answer in the coverage matrix and the PRD — not in chat only.
4. Revisit at phase 6: anything still unasked is a gap the final audit will find.
