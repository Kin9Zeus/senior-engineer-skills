# Changelog

All notable changes to this project are documented here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

For a skill suite, versioning means:

- **Major** — a skill is removed or renamed, or the plugin structure changes in a
  way that breaks an existing install.
- **Minor** — a new skill, command, agent or script; a substantial expansion of
  existing guidance.
- **Patch** — corrections, clarifications, script fixes, documentation.

---

## [1.2.0] — 2026-11-30

Guided project delivery. A new-project path that takes anyone — beginner or expert — from idea
to launch in gated phases, with a coverage matrix so that no area is silently skipped. It
records that every area was *considered*; it does not promise defect-free software.

### Security

Found while reviewing this release: three scripts treated **file names as code**. The scripts
are meant to be run on repositories you did not write, so a hostile file name was an attack
vector.

- `git-hygiene.sh` (new in this release): a tracked file name such as `$(touch PWNED)x` ran
  as a shell command during the large-file check.
- `php-check.sh` and `rotation-inventory.sh` (shipped in 1.1.0 and 1.1.1): a file name
  containing `|` injected `sed` flags, allowing an arbitrary file write in the current
  directory.

All three now treat file names as data (`git ls-tree` for sizes; `printf` instead of
interpolating into `sed`), print them with terminal control characters stripped, and use
POSIX `[[:space:]]` instead of `\s`. A new CI step (`Scripts treat file names as data`) runs
every script against hostile names and fails the build if anything is created. **If you
installed 1.1.0 or 1.1.1, update, and avoid running `php-check.sh` or
`rotation-inventory.sh` on untrusted repositories until you have.**

`coverage-scan` no longer mistakes the suite's own installed files (`.claude/`, `.cursor/`,
`.codex/`, `.gemini/`, `.agents/`) for project evidence, and the PowerShell version no longer
walks `node_modules`.

### Brand

- The logo in `banner.svg` and `mark.svg` is now the **official file**, `assets/devleck-logo.png`,
  embedded unchanged. Version 1.0.0 shipped a hand-drawn vector imitation that only
  approximated it. The validator now fails if the embedded bytes differ from the PNG, and
  `AGENTS.md` states the rule: the logo is a file, never a drawing.
- READMEs gain a navigation row and a "what's new" callout.

### Skills (+6 → 26)

| Skill | Covers |
|---|---|
| `project-lifecycle` | The gate layer: nine phases with entry/exit gates, a 33-row coverage matrix (done / N/A / deferred — never unknown), hidden-requirements list, project-type playbooks (web app, site, e-commerce, API, mobile, desktop, CLI/library, bot, data/AI, game, extension, content), guided/standard/expert modes; templates for the phase plan, matrix, definition of done and brief |
| `product-discovery` | Problem statement, jobs to be done, riskiest-assumption tests, MoSCoW and MVP slicing, non-functional requirements, user stories, metrics and privacy-aware analytics; PRD and user-story templates |
| `ux-ui-design` | Information architecture, flows, wireframes, usability heuristics, the screen-state matrix, design tokens and components, forms and tables, microcopy; UX brief and screen-spec templates |
| `frontend-engineering` | Rendering strategy, architecture and state taxonomy, data layer, forms, error handling, client-side security, budgets, tests, i18n, PWA, mobile and desktop delivery |
| `backend-engineering` | Layering, validation and object-level authorisation, idempotency, transactions and concurrency, outbox, jobs, caching, integrations (payments, email, SMS, auth, storage, AI), reliability, audit log |
| `git-github-workflow` | Repo setup, commits and PRs, rulesets, Actions hardening, Dependabot, releases and SemVer, recovery and safe history rewriting, the pre-public gate; PR, repo-file, SECURITY and release-notes templates |

### Commands (+6 → 20)

`/snr-start` · `/snr-phase` · `/snr-gaps` · `/snr-discover` · `/snr-design` · `/snr-git`

### Agents (+5 → 13)

`snr-project-guide` · `snr-gap-hunter` · `snr-ux-reviewer` · `snr-frontend-auditor` ·
`snr-backend-auditor`

### Scripts (+2, each in `.sh` and `.ps1`)

- `project-lifecycle/scripts/coverage-scan` — which baseline artefacts exist, mapped to
  coverage-matrix rows (presence, not quality)
- `git-github-workflow/scripts/git-hygiene` — tracked secrets and history, large files,
  executable bits, merged and stale branches, commit habits, Actions hygiene

### Added to existing skills

- `web-presence-audit`: **GEO** — a new Layer 5 and `references/generative-search.md`
  (dated 2026-11-30, with each operator's crawler documentation: search vs training
  crawlers, what Google states about AI features, `llms.txt` as an unproven proposal,
  content and entity practice, honest measurement). The `robots.txt` template's AI-crawler
  block now separates the visibility decision from the training decision; `/snr-web` and
  `snr-web-auditor` check it
- `senior-engineer`: a **Guided build** mode and router rows for the new skills;
  `project-blueprint`, `/snr-build` and `engineering-standards` point to the new skills
  instead of duplicating phase lists
- Both READMEs, installers, manifests, banner, cookbooks (recipes 15–16) and `AGENTS.md`
  updated

---

## [1.1.1] — 2026-10-23

Plugin manifest fix. Found by running `claude plugin validate .`, which CI does not.

### Fixed

- `plugin.json`: removed `"agents": "./agents/"`. Claude Code requires `agents` to be
  `.md` file paths; the directory form failed validation. The `agents/` directory is
  discovered automatically when the key is omitted.
- `marketplace.json`: removed the unsupported `metadata.homepage` field.

### Added

- `plugin.json`: `icon` (the 1024×1024 Devleck logo)
- `validate.mjs` now rejects a directory-form `agents` value and a missing `icon`
  file, so this cannot regress
- `SECURITY.md`: Spanish section brought to parity with the English one

---

## [1.1.0] — 2026-10-23

Security response and authorised testing. Prompted by two incidents disclosed on
21 October 2026: Railway's possible exposure of stored customer environment
variables, and PHP's emergency fix for two critical unauthenticated
remote-code-execution flaws (CVE-2026-109618, CVE-2026-109619). Incident facts are
dated 2026-10-23 and link their primary sources.

### Skills (+5 → 20)

| Skill | Covers |
|---|---|
| `security-incident-response` | Triage into four classes, ordered upstream-first secret rotation with proof the old value is dead, provider-side log hunting, persistence checklist, recovery, notification flag; Railway case file; incident timeline and rotation tracker templates |
| `php-hardening` | php2shell response (inventory, patch, restart, verify the running build, interim mitigations, compromise assessment), php.ini / FPM / nginx / Apache / container baseline, PHP-specific code flaws, Composer, WordPress, Laravel, Symfony |
| `pentest-methodology` | Authorisation gate and rules of engagement, scope guard, white/grey/black-box method, web / API (OWASP API Top 10) / infrastructure test plans, tooling and a local practice lab, reporting and retest; RoE and report templates |
| `cloud-security` | "Assume the platform is breached": the secrets ladder, blast-radius questions, OIDC federation, egress control, PaaS / AWS / GCP / Azure / container / Kubernetes / IaC checklists, rotation drills |
| `ai-security` | Prompt injection, the private-data / untrusted-content / outbound-channel overlap, excessive agency, output handling, RAG and tenant isolation, MCP / skill / instruction-file supply chain, AI-provider key and spend protection, an attack-suite eval design |

### Commands (+7 → 14)

`/snr-incident` · `/snr-rotate` · `/snr-php` · `/snr-pentest` · `/snr-cloud` ·
`/snr-ai-security` · `/snr-threatmodel`

### Agents (+4 → 8)

`snr-incident-responder` · `snr-pentester` · `snr-cloud-auditor` · `snr-php-auditor`

### Scripts (+3, each in `.sh` and `.ps1`)

- `security-incident-response/scripts/rotation-inventory` — secret **names** the
  repository reads or defines, never values
- `php-hardening/scripts/php-check` — declared PHP versions, CLI build against the
  fixed releases, ini values, PHP risk patterns
- `pentest-methodology/scripts/scope-guard` — refuses hosts and IPs outside a signed
  scope file or after its expiry

### Changed

- `senior-engineer`: routes the new skills; non-negotiable bar now includes runtime
  currency and blast-radius-limited credentials; description covers security events
- `security-hardening`: new section on platform and runtime failure; routing to the
  new skills; secret-value guidance
- `project-audit`: security extensions table (PHP, platform, AI, compromise, testing)
- `devops-platform`, `release-readiness`: platform-breach, rebuild-on-advisory and
  rotation-readiness checks added; launch checklist gains runtime and rotation gates
- `role-playbooks`: Penetration Tester and Incident Responder playbooks; platform
  trust and runtime currency in the AppSec playbook
- `secret-scan`: PHP include/`phpinfo` sinks, remote-script-to-shell, unpinned CI
  actions
- `/snr-harden` and `snr-security-auditor`: look beneath the code and hand off
- README (English and Spanish), installers, manifests and `AGENTS.md` updated;
  the install section now covers Windows, macOS and Linux side by side
- CI: GitHub Actions pinned to commit SHAs, with Dependabot keeping them current

---

## [1.0.0] — 2026-08-24

First public release.

### Skills (15)

| Skill | Covers |
|---|---|
| `senior-engineer` | The router and the standard: discovery protocol, severity rubric, role playbooks, recurring anti-patterns |
| `project-audit` | 15-domain audit, architecture review, per-stack playbooks, 30-minute quick scan, report template |
| `project-blueprint` | Stack selection, architecture patterns, day-one scaffold checklist, product-type blueprints, ADR/README/config templates |
| `security-hardening` | OWASP Top 10 checklist, authorization patterns, authentication patterns, security headers and CSP, supply chain, 30-minute threat model |
| `database-engineering` | Schema design, indexing and query plans, zero-downtime migrations, backups and restore drills, data lifecycle and erasure |
| `api-contracts` | REST house style, error envelopes, idempotency, versioning, rate limits, webhooks, integration patterns |
| `devops-platform` | Pipeline design, infrastructure as code, environments, deploy and rollback, containers, secrets, DR, cost |
| `observability-slo` | Telemetry setup, correlation ids, SLOs and error budgets, alerting on symptoms, incident response and postmortems |
| `testing-strategy` | Test pyramid, coverage policy, test patterns, flake control, specialised testing (load, security, a11y, contract, mutation, property) |
| `performance-engineering` | Core Web Vitals diagnostic order, frontend techniques, backend profiling, caching, capacity planning |
| `accessibility-audit` | WCAG 2.2 AA checklist, accessible component patterns, manual and automated testing protocol |
| `web-presence-audit` | Technical SEO, on-page metadata, structured data (including `LocalBusiness` and `FAQPage`), trust and conversion surface |
| `privacy-compliance` | Data inventory from code, cookie consent, rights pipeline (export and deletion), governance |
| `release-readiness` | Go/no-go gate, launch checklist with verification commands, runbook template |
| `engineering-standards` | Conventions, git and review practice, documentation |

### Commands (7)

`/snr-audit` · `/snr-build` · `/snr-harden` · `/snr-web` · `/snr-privacy` ·
`/snr-ship` · `/snr-scorecard`

### Agents (4)

`snr-security-auditor` · `snr-data-auditor` · `snr-web-auditor` · `snr-architect`

### Scripts

Read-only, POSIX shell and PowerShell, no dependencies beyond `curl`, `grep` and
`git`:

- `project-audit/scripts/recon.{sh,ps1}` — stack, state layer, tests, CI, risk
  signals, third parties
- `security-hardening/scripts/secret-scan.{sh,ps1}` — credential patterns in the
  working tree and git history, injection sinks, configuration weaknesses
- `web-presence-audit/scripts/web-check.{sh,ps1}` — live URL surface check across
  transport, crawlability, metadata, social, structured data, images and trust
  pages

### Templates

Audit report · ADR · README skeleton · config contract · `robots.txt` · 404 page
· FAQ page · case study · thank-you page · **privacy policy (English and
Spanish)** · cookie policy · subprocessor list · deletion request flow · go/no-go
verdict · runbook

### Documentation

- `README.md` and `README.es.md` — full documentation in English and Spanish
- `CONTRIBUTING.md` — the editorial standard, bilingual
- `SECURITY.md` — disclosure policy, bilingual
- `AGENTS.md` — conventions for AI assistants working on this repository

### Installation

- Claude Code plugin marketplace (`.claude-plugin/marketplace.json`)
- `npx skills add` for 40+ agents
- `install.sh` / `install.ps1` with agent auto-detection, `--project`,
  `--dry-run` and `--uninstall`

---

[1.0.0]: https://github.com/Kin9Zeus/senior-engineer-skills/releases/tag/v1.0.0
