# Project-type playbooks

Same nine phases, different weights. For each type: **where the effort goes**, what
is **mandatory beyond the default**, the **gaps that recur**, and the skills to load.
Technology names are examples; check current documentation before choosing versions
or tools. For deeper architecture per type see
`project-blueprint/references/product-type-blueprints.md`.

---

## Marketing / brochure / portfolio website
**Weight:** 2 design, 5 build, 6 harden (SEO, GEO, a11y, performance). Light backend.
**Mandatory:** unique title and description per page, sitemap, robots, custom 404,
structured data, social preview, Core Web Vitals, accessible navigation, contact form
with spam control, privacy policy + consent if any tracking, analytics with consent,
a clear primary call to action, content ownership.
**Recurring gaps:** images unoptimised; no alt text; forms that silently fail; AI
crawlers blocked by accident; no analytics events for the CTA; stale copyright; broken
OG image.
**Skills:** `ux-ui-design`, `frontend-engineering`, `web-presence-audit`,
`accessibility-audit`, `performance-engineering`, `privacy-compliance`.

## Web application (SaaS, dashboard, internal tool)
**Weight:** 1 discovery, 3 architecture, 5 build, 6 harden. Authorization is the risk.
**Mandatory:** authentication, **object-level authorization tests**, roles, validation
at the boundary, audit log for sensitive actions, tenancy decision, pagination,
background jobs, email, backups + restore drill, rate limits, error tracking, admin
tooling, data export and deletion, plans/limits if billed.
**Recurring gaps:** IDOR; no empty/error states; no admin view; migrations that lock
tables; no job retries; email deliverability; settings/billing pages forgotten.
**Skills:** all of `backend-engineering`, `frontend-engineering`, `security-hardening`,
`database-engineering`, `api-contracts`, `testing-strategy`, `privacy-compliance`.

## E-commerce / marketplace
**Weight:** 3 (payments and data), 5, 6 (security, legal, performance).
**Mandatory:** hosted payment provider (never touch raw card data), webhook signature
verification and idempotency, order state machine, inventory consistency, tax/VAT and
shipping rules, refunds and failed-payment flows, receipts by email, consumer-law pages
(returns, terms) **(law)**, fraud controls, product structured data, performance on
mobile, abandoned-cart and analytics with consent, accessibility of checkout.
**Recurring gaps:** double charges on retry; stock oversell; no refund tooling; price
shown vs charged mismatch; product pages not indexable; legal pages missing.
**Skills:** `backend-engineering`, `api-contracts`, `security-hardening`,
`web-presence-audit`, `privacy-compliance`, `performance-engineering`.

## API / backend service as the product
**Weight:** 3 (contract), 5, 6. UX is the developer experience.
**Mandatory:** OpenAPI, versioning and deprecation policy, authentication and scopes,
rate limits and quotas, pagination, idempotency keys, consistent error envelope,
webhooks with signing, sandbox, changelog, status page, SDK or examples, contract tests.
**Recurring gaps:** breaking changes without notice; unbounded list endpoints; no
per-key limits; weak docs; leaked keys not revocable.
**Skills:** `api-contracts`, `backend-engineering`, `security-hardening`,
`observability-slo`, `testing-strategy`.

## Mobile app (iOS / Android / cross-platform)
**Weight:** 2 design, 5 build, 6 (store compliance, security, accessibility).
**Mandatory:** offline and flaky-network behaviour, permissions asked in context,
secure token storage, deep links, push notifications, crash reporting, app signing and
release process, store listing assets, **store policy review (check the current store
guidelines)**, privacy disclosures, accessibility (screen readers, text scaling),
forced-update/versioning plan, backend API versioning for old app versions in the wild.
**Recurring gaps:** no plan for old versions; permission prompts at launch; no account
deletion in-app (stores may require it — check current policy); background limits; no
crash reporting; dark mode and large text untested.
**Skills:** `frontend-engineering` (mobile reference), `ux-ui-design`, `api-contracts`,
`privacy-compliance`, `security-hardening`.

## Desktop application
**Weight:** 3 (update model), 5, 6 (signing, security).
**Mandatory:** auto-update mechanism and signing, code signing certificates, installer
per OS, crash reports, local data storage and migration, permissions/sandbox,
accessibility, offline behaviour, licence/activation if paid.
**Recurring gaps:** unsigned binaries (OS warnings); no update path; storing secrets in
plain config; no data migration between versions.

## CLI tool / library / SDK
**Weight:** 3 (API surface), 5, 7 (release/distribution).
**Mandatory:** a stable, documented public API; semantic versioning and changelog;
`--help`, exit codes, machine-readable output; examples; tests across supported
runtimes; package metadata and licence; supply-chain hygiene (provenance, 2FA on
registry accounts, trusted publishing where available); security policy; deprecation
policy; minimal dependencies.
**Recurring gaps:** breaking changes in minor versions; undocumented flags; no
reproducible release; install scripts that execute arbitrary code.
**Skills:** `git-github-workflow`, `testing-strategy`, `engineering-standards`,
`security-hardening`.

## Bot / automation (chat, WhatsApp, workflows, scrapers)
**Weight:** 1 (what it may and may not do), 3, 5, 6 (security, platform policy).
**Mandatory:** the platform's current terms and message policies (check them); opt-in
and opt-out handling **(law)**; webhook verification; idempotent handlers (platforms
retry); rate-limit and backoff; conversation state storage; human hand-off; logging
without personal data; secrets for every integration scoped and capped; failure alerts;
if an AI model is behind it, `ai-security`.
**Recurring gaps:** duplicate replies on retries; no opt-out; no hand-off; prompt
injection through user messages; unbounded cost.
**Skills:** `backend-engineering`, `api-contracts`, `ai-security`, `observability-slo`,
`privacy-compliance`.

## Data / ML / AI product
**Weight:** 1 (problem and data rights), 3, 5 (evaluation), 6.
**Mandatory:** data provenance and licensing, personal-data handling, train/evaluate
split and an evaluation set you trust, monitoring for drift and quality, cost per
request, caching and fallbacks, prompt/model/version management, human review for
high-stakes outputs, disclosure to users, reproducible pipelines, secrets and spend
caps, `ai-security`.
**Recurring gaps:** no evaluation; unbounded cost; untracked prompt changes; leaking
private data into context; no fallback when the provider is down.
**Skills:** `ai-security`, `backend-engineering`, `database-engineering`,
`observability-slo`, `privacy-compliance`.

## Game
**Weight:** 1 (core loop), 2 (feel), 5, 6 (performance, platforms).
**Mandatory:** the core loop prototyped first; target hardware and frame-time budgets;
save-data migration; input and accessibility options; anti-cheat/trust boundary if
online (never trust the client); analytics with consent; store/platform requirements;
content ratings; crash reporting; asset licensing; build pipeline per platform.
**Recurring gaps:** trusting the client; no save migration; accessibility ignored;
scope creep before the loop is fun.

## Browser extension
**Weight:** 3 (permissions), 5, 6 (store review, privacy).
**Mandatory:** minimal permissions with justification, content-security rules, no
remote-code loading, privacy disclosure, storage migration, update/review process of
each store (check current policies), secure messaging between contexts.
**Recurring gaps:** requesting broad permissions; remote script injection; unclear data
collection statement.

## Content site / blog / documentation
**Weight:** 2, 5, 6 (SEO, GEO, accessibility).
**Mandatory:** information architecture, templates, editorial workflow, redirects when
URLs change, feeds, sitemap, structured data (article, breadcrumb), internal linking,
search, accessibility, performance, licensing of content, answer-first writing for
AI assistants, last-updated dates.
**Recurring gaps:** orphan pages; duplicate titles; no redirects after restructure;
images without alt; no content owner.

---

## Choosing depth by risk, not by type

Raise depth on any phase when the project handles **money, personal or sensitive data,
children, health, safety, public exposure, or regulated activity**. Lower it for a
prototype that will be thrown away — but then say so in the brief and **do not let the
prototype quietly become production**.
