# Coverage matrix — every domain, the question, and what "done" looks like

Use with `templates/coverage-matrix.md`. For each row, ask the question in the
user's own terms, record the answer, and mark ✅ / ➖ / ⏳ — never leave ❓ at a gate.
"Evidence" is a concrete artefact: a path, a test, an ADR, a URL, a screenshot.

---

## Product

| ID | Domain | Ask | Done looks like | Skill |
|---|---|---|---|---|
| P1 | Problem & users | Who is it for, and what do they do today without it? | Problem statement, segments, jobs to be done | `product-discovery` |
| P2 | Scope & requirements | What is in the first release, what is explicitly out? | PRD with ranked MVP and NFRs with numbers | `product-discovery` |
| P3 | Success metrics | How will we know it worked? | 1–3 metrics with targets and an event plan | `product-discovery` |

## Experience

| ID | Domain | Ask | Done looks like | Skill |
|---|---|---|---|---|
| X1 | Flows & information architecture | What are the main journeys; how is it navigated? | Flow diagrams; sitemap/nav; first-run path | `ux-ui-design` |
| X2 | UI system & states | What does every screen look like when empty, loading, failing? | Tokens; component list; screen specs with all states | `ux-ui-design` |
| X3 | Content & microcopy | Who writes the words — errors, empty states, emails? | Voice notes; error-message set; email copy | `ux-ui-design` |
| X4 | Accessibility | Who might not be able to use it as designed? | WCAG 2.2 AA plan and checks; keyboard path; contrast | `accessibility-audit` |
| X5 | Internationalisation | Other languages, currencies, time zones, scripts? | Decision recorded; strings externalised if yes | `frontend-engineering` |

## Engineering

| ID | Domain | Ask | Done looks like | Skill |
|---|---|---|---|---|
| E1 | Architecture & decisions | What did we decide that is expensive to change? | ADRs; diagram; named first bottleneck | `project-blueprint` |
| E2 | Frontend | Rendering strategy, state, forms, errors, browsers? | Frontend ADR; component conventions; states implemented | `frontend-engineering` |
| E3 | Backend | Where does logic live; jobs, queues, files, email? | Layering; validation at the boundary; background-job design | `backend-engineering` |
| E4 | Data | What do we store, for how long, who can see it? | Schema with constraints; tenancy; PII tagged; retention | `database-engineering` |
| E5 | API & integrations | What do we expose and consume? | OpenAPI/schema; error envelope; webhook verification; rate limits | `api-contracts` |
| E6 | Performance | What is fast enough? | Budgets (LCP/INP/p95); measured; load-tested at expected peak | `performance-engineering` |
| E7 | Testing | What proves it works and keeps working? | Pyramid; core-transaction tests; CI blocks on red | `testing-strategy` |

## Trust

| ID | Domain | Ask | Done looks like | Skill |
|---|---|---|---|---|
| T1 | Security | What could an attacker do and how do we stop it? | Threat model; authz tests; secrets clean; headers/CSP; scan clean | `security-hardening` |
| T2 | Privacy & data rights | What personal data, where, for how long, can users delete it? | Inventory; policy; consent gating; deletion/export | `privacy-compliance` |
| T3 | Legal & compliance | Terms, licences, regulated domain, payments, children, health? | Terms; third-party licence review; regulator flags with counsel | `privacy-compliance` |
| T4 | Supply chain | What do we depend on and trust? | Lockfile; audit clean; pinned CI actions; licence policy | `security-hardening` |
| T5 | AI features (if any) | Does a model read untrusted text or call tools? | Overlap broken; keys scoped and capped; evals | `ai-security` |

## Visibility

| ID | Domain | Ask | Done looks like | Skill |
|---|---|---|---|---|
| V1 | SEO & public surface | Should search engines find and present it well? | Unique titles/descriptions; sitemap; robots; 404; schema; internal links | `web-presence-audit` |
| V2 | GEO (AI search) | Should AI assistants find and cite it correctly? | Crawler policy decided; answer-first content; entity facts consistent | `web-presence-audit` |
| V3 | Trust surface | Why should a visitor believe us? | About, pricing, contact, case studies, status/security pages | `web-presence-audit` |

## Delivery

| ID | Domain | Ask | Done looks like | Skill |
|---|---|---|---|---|
| D1 | Git & GitHub | How is the code stored, reviewed, protected, released? | `.gitignore`; ruleset; PR template; CI; Dependabot; SemVer tags | `git-github-workflow` |
| D2 | CI/CD & environments | How does a change reach users? | Pipeline; staging; one-command deploy; rollback | `devops-platform` |
| D3 | Infrastructure & cost | What does it run on and cost per month? | IaC or documented setup; budget alert; cost estimate | `cloud-security` |
| D4 | Observability | How will we know it is broken? | Structured logs; error tracking; health; one paging alert | `observability-slo` |
| D5 | Backup & recovery | Can we get data back, and how fast? | Automated backups; **restore drill done** and timed | `database-engineering` |
| D6 | Release & rollback | How do we launch, and how do we undo it? | Go/no-go; rehearsed rollback; runbook | `release-readiness` |

## Sustain

| ID | Domain | Ask | Done looks like | Skill |
|---|---|---|---|---|
| S1 | Documentation | Can a newcomer run, change and deploy it? | README (15-minute start); ADRs; runbook; API docs | `engineering-standards` |
| S2 | Operations & support | Who answers users and who is paged? | Support channel; response promise; on-call; status page | `observability-slo` |
| S3 | Maintenance | Who keeps it updated? | Dependency cadence; rotation schedule; audit cadence | `project-audit` |
| S4 | Incident readiness | What if it is breached or down? | Incident process; rotation runbook; contacts | `security-incident-response` |

---

## Running the matrix

1. Copy the table into the project's `docs/project/PHASES.md` (or use the template).
2. At **Phase 0** mark obviously inapplicable rows ➖ with a reason (no payments →
   part of T3; internal tool → V1/V2/V3 ➖).
3. At **every gate** the rows owned by that phase and all earlier phases must be free
   of ❓.
4. A row can only be ➖ if the *user* agrees with the reason. "Probably not needed" is
   ❓.
5. A ⏳ row needs `owner · date · risk until then`. More than a handful of ⏳ rows
   means the scope is too big or the date is fiction.
6. Re-run the matrix after any significant change (new data type, new integration,
   new country, new payment flow) — those reopen rows.
