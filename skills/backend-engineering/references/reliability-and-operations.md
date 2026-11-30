# Reliability and operations in the backend

How the service behaves when things go wrong — which, at scale or over time, they will.

---

## 1 · Timeouts, retries, breakers

| Mechanism | Rule |
|---|---|
| **Timeouts** | Every network call has connect and total timeouts, shorter than the caller's. Database queries have statement timeouts. No default "infinite". |
| **Retries** | Only idempotent operations; exponential backoff with jitter; a small cap (2–3) and a **retry budget** so a failing dependency isn't hammered. Never retry on 4xx validation errors. |
| **Circuit breaker** | After N failures, stop calling for a cool-down and fail fast/fallback; half-open probes. |
| **Bulkheads** | Separate pools/queues per dependency or workload so one slow integration doesn't starve everything. |
| **Fallbacks** | Cached/stale data, degraded feature, queued for later; decide per feature and show the user. |
| **Backpressure** | Bounded queues; reject (429/503) rather than accept unbounded work. |

Test them: inject latency and failures in staging; confirm the service degrades rather
than collapses.

## 2 · Health, readiness and shutdown

- **Liveness**: process is up (cheap, no dependencies). **Readiness**: can serve traffic
  (database, essential dependencies, migrations applied). Don't make liveness depend on the
  database or the orchestrator will restart-loop during an outage.
- **Graceful shutdown:** on SIGTERM stop accepting, finish in-flight requests within a
  deadline, drain jobs, close pools, flush logs/metrics.
- **Startup:** validate config, run (or verify) migrations, warm caches, only then report
  ready.
- **Version endpoint** (build id, commit) that you control — never expose `phpinfo`-like
  dumps; use it to verify the running build after a deploy.

## 3 · Migrations on deploy

Expand → migrate → contract: add columns/tables compatible with old code; deploy code
that writes both/reads new; backfill in batches (throttled); drop old structures in a
later release. Avoid long locks (concurrent index builds, batched updates); every
migration has a rollback or a forward-fix plan; rehearse on a production-sized copy;
never edit a migration that has been applied. Details: `database-engineering/references/migrations.md`.

## 4 · Configuration and secrets

Validated typed config object created at boot; secrets from the environment or a manager;
distinct per environment; rotate on a schedule and after incidents
(`security-incident-response`); feature flags centrally evaluated; config changes audited.
Never log config values; redact on dump.

## 5 · Limits everywhere

Request body size, header size, JSON depth, upload size, page size, query complexity (for
GraphQL), per-user concurrency, per-tenant quotas, job runtime, memory per process,
connection pool size. A limit you did not set is a limit an attacker or a bug will find.

## 6 · Observability hooks

- **Structured logs**: timestamp, level, service, version, environment, correlation/trace
  id, route, status, duration, actor id (pseudonymous), outcome; **no** passwords, tokens,
  card data or personal data.
- **Metrics (RED + USE)**: rate, errors, duration per route; saturation of pools, queues,
  CPU, memory; **business metrics** (orders created, payments failed).
- **Tracing** across service/queue boundaries with the correlation id propagated.
- **Alerts on symptoms** (error rate, latency, job age, payment failures), not causes;
  every alert has a runbook (`observability-slo`).
- **Dashboards**: one overview a human actually looks at.

## 7 · Audit log

For sensitive actions (login, permission change, data export/deletion, payment,
configuration change, admin impersonation): **who, what, which object, when, from where,
before/after, result**. Append-only, access-controlled, retained per policy, free of
secrets and unnecessary personal data. Expose to admins/customers where it builds trust.

## 8 · Data protection in the service

Encrypt in transit (TLS) and at rest (provider-managed keys at least); field-level
encryption for the most sensitive items with key rotation; hash passwords with a modern
algorithm; never store card data; minimise and expire personal data; **backups encrypted
and restored in a drill**; access to production data audited and exceptional.

## 9 · Capacity and cost

Know the first bottleneck (usually the database, then a third party, then CPU).
Load-test at expected peak and 2–3×; set autoscaling bounds and **budget alerts**; cap
concurrency to downstreams; watch cost per request/tenant; delete unused resources;
store cold data cheaply.

## 10 · Resilience drills

Quarterly: restore a backup; fail over (if you have replicas); kill a worker mid-job;
revoke a key and rotate; simulate a dependency outage; run the incident process
(`security-incident-response`). Record time taken; fix what was slow.

## 11 · Deployment safety

Immutable artefact; staging parity; migrations separated from code when risky; **canary or
rolling** releases with automated rollback on error-rate/latency regression; feature
flags for dark launches; **one-command rollback rehearsed**; post-deploy verification of
the running build and a smoke test of the core transaction.

## 12 · Runbook skeleton (per alert)

```
Alert:      error rate > 2% for 5 min on POST /orders
Impact:     customers cannot check out
First look: dashboard X; recent deploys; dependency status pages
Likely causes & checks: payment provider outage · DB pool exhausted · bad deploy
Mitigations: roll back last deploy · disable feature flag · scale workers
Escalate to: … Communicate: status page + support macro
After:      postmortem (blameless), action items with owners
```
