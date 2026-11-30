# Service design patterns

Concrete patterns for the backend slice. Pseudocode is language-agnostic.

---

## 1 · A use case, end to end

```
function createInvoice(actor, input):
    require(policy.canCreateInvoice(actor, input.customerId))     # authorise the OBJECT
    data = InvoiceInput.parse(input)                              # validated at boundary already; re-assert invariants
    customer = customers.findByIdForTenant(data.customerId, actor.tenantId)   # scoped query
    if not customer: raise NotFound
    invoice = Invoice.create(customer, data.lines, clock.now())   # pure domain: totals, rounding, state
    with transaction():
        invoices.save(invoice)                                    # constraints in DB
        outbox.add(InvoiceCreated(invoice.id))                    # same transaction
    audit.record(actor, "invoice.create", invoice.id)
    return invoice.toDTO()
# after commit, a worker sends the email and webhooks idempotently
```

Observe: actor passed explicitly; authorisation first; scoped read; pure domain; single
short transaction; outbox for side effects; audit entry; DTO out (not the ORM entity).

## 2 · Domain modelling

- **Make illegal states unrepresentable.** Use enums/state machines for lifecycles
  (`draft → sent → paid → void`); transitions are functions that validate the *from*
  state; store the state and a history.
- **Value objects** for money, email, quantity, date ranges — validated at creation.
- **Invariants live in one place** (the entity/aggregate) and are also guarded by database
  constraints (`CHECK`, `UNIQUE`, `FOREIGN KEY`).
- **Aggregates are small.** Reference other aggregates by id, not by object graph.
- **Naming from the business language** (ubiquitous language): the code reads like the
  PRD.
- **Soft delete vs hard delete** and **audit history** decided per entity.

## 3 · Validation layers

| Layer | Checks | Tool |
|---|---|---|
| Transport | size limits, content type, JSON well-formed | server/proxy config |
| Schema | types, required, enums, lengths, formats; **unknown fields rejected** | schema library |
| Semantic | cross-field rules, ranges, existence | use case |
| Authorisation | actor may act on this object | policy |
| Persistence | constraints | database |

Normalise (trim, lower-case emails, Unicode normal form) once at the schema layer. Return
**field-level errors** with stable codes for the UI.

## 4 · Error handling

```
class AppError(code, httpStatus, message, details?)       # known, expected failures
  ValidationError(422)  Unauthenticated(401)  Forbidden(403)  NotFound(404)
  Conflict(409)  RateLimited(429)  DependencyUnavailable(503)
unexpected → log with correlation id → 500 generic message (no internals)
```

Map once, at the edge, to the API envelope. Log **once** at the boundary with context, not
at every layer. Never use exceptions for normal control flow in hot paths. Don't catch
and ignore. Return the same message for "no such user" and "wrong password" on login
paths.

## 5 · Idempotency

```
POST /payments   Idempotency-Key: <client-generated uuid>
  1. INSERT idempotency_keys(key, request_hash, status='in_progress') — unique(key, tenant)
  2. if insert conflicts: load row; if same request_hash → return stored response;
        if different hash → 422 (key reuse); if in_progress → 409/retry-after
  3. perform work in a transaction; store response with the key
  4. keys expire after N days
```

Natural idempotency (PUT, deterministic ids, unique constraints) is simpler where possible.
**Webhook consumers** dedupe on the provider's event id.

## 6 · Transactions and concurrency

- One transaction per use case; keep read-modify-write inside it.
- **Optimistic concurrency:** `UPDATE … SET …, version = version + 1 WHERE id = ? AND
  version = ?`; 0 rows → conflict → reload/retry or tell the user.
- **Pessimistic locks** (`SELECT … FOR UPDATE`) for hot counters and balances; consistent
  lock ordering; short.
- **Unique constraints** as the arbiter for "only one X per Y".
- **Counters/balances:** derive from a ledger of entries (append-only) where auditability
  matters; reconcile.
- **Retry on serialisation/deadlock errors** a small, bounded number of times.
- Don't call external services inside a transaction.

## 7 · Background work

```
enqueue(job, args, idempotencyKey)  →  worker: acquire → do work (idempotent) → ack
                                                   └ failure → retry (backoff, jitter, max N) → dead-letter + alert
```

- Jobs take **ids**, re-load current state (don't trust stale payloads).
- Each job is safe to run twice.
- **Priorities and queues** per workload (email vs reports) so a flood in one doesn't starve
  another.
- **Visibility:** queue depth, age of oldest job, failure rate, runtime p95.
- **Poison messages** go to a dead-letter queue with a runbook entry.
- **Scheduled tasks:** a single scheduler or leader election; idempotent; recorded runs.
- Long exports/imports: chunk, checkpoint, resume.

## 8 · Caching

| Layer | Use | Invalidate by |
|---|---|---|
| HTTP/CDN | Public, cacheable GETs; static assets | TTL, versioned URLs, purge on change |
| Application | Expensive reads, derived data, rate-limit counters | TTL + explicit invalidation on write |
| Database | Query plans/buffers (tune with indexes before caching) | — |

Rules: **cache only after measuring**; keys include tenant and version; set TTLs;
avoid caching authorised data under a shared key; protect against **stampedes** (locks,
jittered TTL, stale-while-revalidate); never cache secrets; have a way to flush; accept
staleness explicitly in the NFRs.

## 9 · Pagination, filtering, sorting, search

- **Cursor (keyset) pagination** for large/changing lists; offset only for small, stable
  ones; always a **max page size**; deterministic order with a tie-breaker (`id`).
- **Filters and sort fields from an allowlist**, mapped to indexed columns.
- **Search:** database full-text first; add a search engine only when you need
  relevance, facets or scale; keep it in sync via the outbox; **apply authorisation to
  results**; index minimal personal data.
- Count queries are expensive — don't offer exact totals on huge sets.

## 10 · Time, ids and money

- **IDs:** UUIDv7/ULID for public identifiers (no enumeration, roughly sortable); never
  expose sequential integers.
- **Time:** instants in UTC with time zone info kept separate for display; recurring
  events stored as rule + zone; test daylight-saving transitions.
- **Money:** minor units + currency; allocation rules (splitting remainders) tested;
  tax computed by a documented rule or a provider; keep the calculation inputs for audit.

## 11 · Rate limiting and abuse

Limit by user, API key and IP with sensible buckets (login, reset, signup, expensive
endpoints stricter); return 429 with `Retry-After`; progressive delays/lockouts for auth;
CAPTCHA or proof-of-work only where needed; quotas per plan; detect scraping/enumeration;
protect expensive queries and exports; behind a proxy, trust only your proxy's forwarded
headers.

## 12 · Testing the backend

Unit tests for the domain; **integration tests against a real database** (containerised)
for use cases, constraints and migrations; contract tests for the API and for provider
integrations (sandbox/recorded); **authorisation matrix tests** (actor × resource ×
action); concurrency tests for contended operations; idempotency tests (call twice);
failure-injection tests (timeouts, 500s from dependencies); load tests at expected peak
(`performance-engineering`). Time and randomness are injected.
