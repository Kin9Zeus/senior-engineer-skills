# Definition of done

Two checklists: one **per slice** (a feature or fix) and one **per release**. Copy the
one you need into the pull request or the release issue. A box is ticked only with
evidence you can point to.

---

## Per slice (phase 5)

**Understood**
- [ ] Acceptance criteria written (Given / When / Then) and agreed
- [ ] Failure paths listed: invalid input, no permission, timeout, partial failure

**Built**
- [ ] Input validated at the boundary with a schema; unknown fields rejected
- [ ] **Authorisation checked for this specific object** (tenant/owner), not just "logged in"
- [ ] Money, time and identifiers use the right types (integer minor units, UTC, UUIDs)
- [ ] Errors handled explicitly; user sees a helpful message; nothing swallowed
- [ ] Database change is a reversible migration; constraints in the database
- [ ] No secret, personal data or token in code, logs or error messages
- [ ] Idempotent where it can be retried (payments, webhooks, jobs)

**Experienced**
- [ ] Empty, loading, error and no-permission states implemented
- [ ] Keyboard reachable, visible focus, labelled controls, sufficient contrast
- [ ] Works at phone width; copy reviewed; no layout shift

**Proven**
- [ ] Tests for the rule and for the failure path; a test that fails without the fix
- [ ] A cross-user test if it touches user-owned data
- [ ] CI green; no new lint, type or audit failures

**Shippable**
- [ ] PR small and described (what, why, how verified, risk)
- [ ] Reviewed; merged with the repo's merge policy; branch deleted
- [ ] Deployed to staging and exercised there
- [ ] Docs, changelog and ADR updated if a decision changed
- [ ] Metrics/events added if the PRD calls for them (with consent where required)

---

## Per release (phase 7)

- [ ] `release-readiness` go/no-go signed: explicit **GO**, accepted risks named
- [ ] No open P0/P1; deferred list has owners and dates
- [ ] Coverage matrix: no ❓
- [ ] Backup restored in a drill, with measured recovery time
- [ ] Rollback rehearsed on staging; previous version tagged
- [ ] Secrets rotated if any were ever shared; spend caps set on every metered service
- [ ] Monitoring live; one alert pages a human; runbook for the three likeliest failures
- [ ] Privacy policy, consent and deletion path live and tested
- [ ] SEO/GEO basics verified on the production URL (titles, sitemap, robots, 404, schema, crawler policy)
- [ ] Accessibility checked with keyboard and a screen reader
- [ ] Legal pages and contact in place; licences reviewed
- [ ] Support channel and response-time promise published
- [ ] Version tagged (SemVer); release notes written from the changelog
- [ ] Post-launch watch scheduled for the first 48 hours
