# Frontend quality and delivery

Proof that it works, stays fast, and ships safely.

---

## 1 · Testing pyramid for the frontend

| Layer | Tests | Tooling idea | Count |
|---|---|---|---|
| **Unit** | Pure functions, formatters, reducers, schema parsing | Test runner of your stack | Many, fast |
| **Component** | Behaviour from the user's view (roles, labels, interactions), states | Testing library + DOM environment | Many |
| **Integration** | A feature with a mocked network boundary (mock the **HTTP**, not your own code) | MSW-style mocking | Some |
| **E2E** | Critical journeys in a real browser: sign-up, core transaction, payment, deletion | Browser automation tool | Few, stable |
| **Visual** | Design-system regression snapshots | Optional | Few |
| **Accessibility** | Automated rules per component + keyboard path in E2E | axe-style checks | Continuous |

Guidelines: query by role/label like a user would, not by CSS class or test id unless
nothing else works; one behaviour per test; deterministic (fake timers, seeded data);
**quarantine flaky tests with an owner and a date**, never ignore; run E2E against a
preview deployment; keep CI under ~10 minutes. Test every error and empty state, not
only success. Details: `testing-strategy`.

## 2 · Performance budgets in CI

- Define budgets: LCP, INP, CLS; JS per route; total image weight; request count.
- Run a lab check (Lighthouse-style) on the preview deployment per PR; fail on regression
  beyond a tolerance; **field data** (real users) is the truth after launch
  (`performance-engineering`).
- Bundle analysis on every release: biggest modules, duplicates, unexpected imports.
- Use `size-limit`-style gates for shared bundles.

## 3 · Build, configuration and environments

- **Reproducible build** from the lockfile; one artefact promoted through environments.
- **Config:** build-time public variables (safe to expose) vs runtime server secrets
  (never in the client). Validate env at build/start and fail loudly. `.env.example`
  documents every key.
- **Source maps:** upload to the error tracker, do not serve publicly unless intended.
- **Cache-busting:** hashed asset names; long cache on assets, short on HTML.
- **Environment banner** on staging so nobody confuses it with production.
- **Preview deployments** per PR with a unique URL, protected from indexing and public
  access where sensitive (noindex, auth).

## 4 · Observability in the browser

- **Error tracking** with release, environment, route, breadcrumbs; scrub personal data;
  alert on new error types and spikes.
- **Real-user monitoring** for Core Web Vitals by route and device class.
- **Structured client logging** minimal and privacy-safe; never log tokens, form content
  or personal data.
- **Product analytics** from the event plan, behind consent where required
  (`product-discovery/references/metrics-and-analytics.md`).

## 5 · Feature flags and safe rollout

- Flags for risky or incomplete features; each with an **owner and a removal date**.
- Server-evaluated where possible; default-off in production; test both states.
- Progressive rollout (percentage/cohort) with a kill switch; watch guardrail metrics.

## 6 · Internationalisation workflow

Extract strings automatically; keep keys stable and descriptive; translators see context;
pseudo-localisation in CI to catch hard-coded text and overflow; plural/gender via ICU-style
messages; locale negotiation (URL > user setting > Accept-Language); `hreflang` and
localised metadata for public pages; fallbacks defined.

## 7 · PWA and offline

Only when it serves the product: installable app, offline reading, background sync. If
you do it: a service worker with a **cache strategy per resource type**, a versioning and
update flow (prompt to reload), never cache authenticated API responses carelessly, a
manifest with icons, and an offline page. Test update behaviour — stale service workers
are a classic production bug.

## 8 · Security checks in CI

Dependency audit; secret scan (`security-hardening/scripts/secret-scan.sh`); lint rules
against `eval`, `innerHTML`, `dangerouslySetInnerHTML` without sanitiser; CSP validated on
the preview; licence check; lockfile integrity; pinned CI actions.

## 9 · Browser/device test plan

A matrix from the support policy: browsers × OS × screen sizes × input modes (touch,
keyboard, screen reader). Automate the common paths; manually test the lowest tier and
one real phone; test with throttled network and CPU; test with JavaScript disabled for
public pages; test with extensions that block trackers (breakage is common).

## 10 · Release checklist (frontend)

- [ ] All states implemented (loading, empty, error, offline, no-permission)
- [ ] Keyboard path and screen-reader pass on core flows
- [ ] Budgets met on production build; field-data monitoring on
- [ ] Error tracking receiving events from the release; source maps uploaded
- [ ] No secrets/dev tooling in the bundle (`grep` the build output)
- [ ] CSP and security headers verified on the deployed URL
- [ ] SEO/GEO basics on public routes (titles, descriptions, canonical, sitemap, robots, schema)
- [ ] 404, error and maintenance pages present
- [ ] Rollback plan: previous build can be redeployed; clients handle stale chunks
- [ ] Analytics respects consent; privacy policy lists processors
