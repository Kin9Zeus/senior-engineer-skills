# Coverage matrix — {{project name}}

Use when you want the matrix on its own (it is also embedded in `phase-plan.md`).
Review at every phase gate. Definitions of each row and what "done" means:
`references/coverage-matrix.md`.

**Marks:** ✅ done — evidence required · ➖ N/A — reason the user agrees with ·
⏳ deferred — owner, date, risk meanwhile · ❓ unknown — not allowed at a gate.

| ID | Domain | Phase owner | Mark | Evidence (path / test / ADR / URL) or reason or owner·date | Last reviewed |
|---|---|---|---|---|---|
| P1 | Problem & users | 1 | ❓ | | |
| P2 | Scope & requirements | 1 | ❓ | | |
| P3 | Success metrics | 1 | ❓ | | |
| X1 | Flows & information architecture | 2 | ❓ | | |
| X2 | UI system & states | 2 | ❓ | | |
| X3 | Content & microcopy | 2 | ❓ | | |
| X4 | Accessibility | 2 → 6 | ❓ | | |
| X5 | Internationalisation | 2 | ❓ | | |
| E1 | Architecture & decisions | 3 | ❓ | | |
| E2 | Frontend | 5 | ❓ | | |
| E3 | Backend | 5 | ❓ | | |
| E4 | Data | 3 → 5 | ❓ | | |
| E5 | API & integrations | 3 → 5 | ❓ | | |
| E6 | Performance | 6 | ❓ | | |
| E7 | Testing | 4 → 5 | ❓ | | |
| T1 | Security | 3 → 6 | ❓ | | |
| T2 | Privacy & data rights | 1 → 6 | ❓ | | |
| T3 | Legal & compliance | 1 → 6 | ❓ | | |
| T4 | Supply chain | 4 | ❓ | | |
| T5 | AI features | 3 → 6 | ❓ | | |
| V1 | SEO & public surface | 2 → 6 | ❓ | | |
| V2 | GEO (AI search) | 2 → 6 | ❓ | | |
| V3 | Trust surface | 2 → 6 | ❓ | | |
| D1 | Git & GitHub | 4 | ❓ | | |
| D2 | CI/CD & environments | 4 | ❓ | | |
| D3 | Infrastructure & cost | 3 → 7 | ❓ | | |
| D4 | Observability | 4 → 7 | ❓ | | |
| D5 | Backup & recovery | 4 → 6 | ❓ | | |
| D6 | Release & rollback | 7 | ❓ | | |
| S1 | Documentation | 4 → 8 | ❓ | | |
| S2 | Operations & support | 7 | ❓ | | |
| S3 | Maintenance | 8 | ❓ | | |
| S4 | Incident readiness | 7 | ❓ | | |

**Counts at this review:** ✅ __ · ➖ __ · ⏳ __ · ❓ __  (❓ must be 0 for rows owned by
this phase or earlier)

## Deferred (⏳) register

| ID | What | Owner | Due | Risk meanwhile | Revisit at gate |
|---|---|---|---|---|---|
| | | | | | |
