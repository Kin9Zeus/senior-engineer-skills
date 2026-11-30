# Integrations with third-party services

Every integration is a dependency you do not control. Provider APIs, prices, limits and
policies change — **read the provider's current documentation and terms** before design,
and record the version/date you relied on in the ADR.

---

## 1 · The integration contract (all providers)

1. **Wrap it** behind your interface (`PaymentGateway`, `EmailSender`) — swap/mocking is cheap.
2. **Credentials:** scoped, per-environment, server-side only, rotatable
   (`cloud-security`), spend cap/alerts where metered.
3. **Timeouts, retries (idempotent only), breaker, fallback** (`reliability-and-operations.md`).
4. **Idempotency keys** on every create call that supports them.
5. **Webhooks inbound:** verify the signature on the **raw body**, check the timestamp,
   dedupe by event id, respond fast (2xx) then process asynchronously, tolerate out-of-order
   delivery, make handlers idempotent, ignore unknown event types gracefully.
6. **Reconcile:** store provider ids; run a periodic reconciliation job comparing your
   records with the provider's; alert on drift.
7. **Sandbox & contract tests** in CI; never test against production credentials.
8. **Observe:** metric for success rate and latency per provider; alert on elevated
   failures; a status-page watcher is a bonus.
9. **Fail safe:** a provider outage degrades a feature, not the whole product; the user is
   told clearly.
10. **Privacy:** minimise personal data sent; DPA/processor record; list in the privacy
    policy; check data location; honour deletion by propagating to the provider
    (`privacy-compliance`).

## 2 · Payments

- Use a **hosted payment page or provider SDK** so raw card data never touches your
  servers; this keeps you at the lowest compliance burden (check the current standard and
  your obligations).
- **Order/payment state machine** driven by **webhooks** (the source of truth), not by the
  browser redirect; the redirect only shows a status page.
- **Idempotent charges**, retry-safe; store provider payment/intent ids.
- Handle: failed payments, 3-D Secure/authentication steps, disputes/chargebacks,
  refunds (full/partial), subscriptions (proration, dunning, grace periods, cancellation),
  tax/VAT/invoices, multiple currencies, payouts if marketplace (**check regulatory
  requirements for holding funds**).
- Test cards and failure scenarios in sandbox; reconcile daily; alert on webhook failures.
- Never log card data; protect refund/admin actions with MFA and audit.
- **Legal/tax**: consumer-law pages, receipts, tax registration — flag to professionals.

## 3 · Email (transactional)

- A **dedicated provider**; a **verified sending domain** with SPF, DKIM and DMARC (start
  with monitoring, then enforce); a subdomain for transactional vs marketing.
- **Bounces and complaints** processed automatically; suppression list honoured; rate
  limits on triggers (password reset, invitations) to prevent abuse.
- **Templates** with plain-text alternative; readable without images and in dark mode;
  links are absolute, HTTPS, single-use for sensitive actions; unsubscribe and preference
  link for non-transactional mail **(law)**.
- **Queue** sending; retry; log message ids, not bodies; no secrets in content.
- Monitor deliverability (spam placement, domain reputation) and test with seed addresses.

## 4 · SMS, WhatsApp and chat platforms

- Review the **platform's current terms and message policies** (opt-in rules, template
  approval, session windows, rate limits, prohibited content) before designing the flow.
- **Opt-in/opt-out** recorded and honoured **(law)**; quiet hours; identify the sender.
- Webhooks for inbound messages and delivery status — verified, idempotent; conversation
  state stored per user; human hand-off path.
- Costs per message: budget alerts and per-user limits; guard against abuse (SMS pumping).
- Don't put sensitive data in message bodies; short-lived links instead.

## 5 · Authentication providers (SSO, social login, identity platforms)

Use a standard (OIDC/OAuth 2.x) via a maintained library or managed identity service —
**never roll your own crypto or token format**. Validate `state`, `nonce`, PKCE where
applicable; exact-match redirect URIs; verify token signature, issuer, audience, expiry;
map the provider's stable subject id (not email) to your user; handle account linking and
email-change safely; support provider outage with a fallback path; keep the provider's
client secrets in the secrets manager; log auth events (`security-hardening/references/auth-patterns.md`).

## 6 · File and object storage

Private buckets by default; **signed, short-lived URLs** for upload and download; validate
type/size server-side; random keys; separate buckets by sensitivity; lifecycle rules for
retention and cost; versioning for important data; virus scanning where uploads are shared;
CDN in front for public assets with cache headers; never serve user uploads from the app
origin without `Content-Disposition` and `nosniff` (`security-hardening`).

## 7 · Search, maps, analytics, CMS, others

- **Search service:** fed from the outbox, apply authorisation at query time, reindex
  procedure documented.
- **Maps/geocoding:** quota and key restrictions (HTTP referrer/IP), caching within terms,
  costs monitored.
- **Analytics/ads/tag managers:** behind consent where required; processors listed; server-
  side events for critical metrics.
- **Headless CMS:** content model versioned; webhook to rebuild; preview with protected
  tokens; fallback if the CMS is down (serve last good build).

## 8 · AI model providers

Treat the model as an **untrusted component with a bill**:
- Keys server-side, per-environment, project-scoped, **hard spend caps** and per-user quotas
  (`ai-security`).
- Timeouts and retries with backoff; streaming handled with cancellation; fallback model or
  graceful message on outage; handle rate limits and content-policy refusals.
- **Prompt/version management** in code with review; log prompt version and token counts, not
  personal content; evaluation set run on every change.
- Validate model output (schema) before using it; never execute it blindly.
- Minimise personal data in prompts; check the provider's data-retention and training
  terms; disclose AI use to users where appropriate.
- Cache deterministic results; bound input/output sizes and tool loops.

## 9 · Choosing a provider — a short checklist

Needs met? Pricing model and a worst-case bill? Limits and quotas? SLA/status history?
Data location, security certifications, DPA? Export/exit path (lock-in)? SDK quality and
maintenance? Support? Sandbox? Webhook reliability and signing? Document the decision in an
ADR with the date and the alternatives considered.

## 10 · Failure drill per integration

For each, answer and record: *What does the user see if it is down for an hour? What data
could be lost or duplicated? How do we recover and reconcile? Who is alerted? What does it
cost if it runs away?*
