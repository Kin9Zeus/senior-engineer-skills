# Branching, review and release workflows

---

## 1 · Pick a branching model deliberately

| Model | Shape | Choose when | Avoid when |
|---|---|---|---|
| **Trunk-based** | `main` + branches of 1–3 days; flags for unfinished work | Web apps, continuous deployment, small/medium teams | You ship versioned installers customers pick |
| **GitHub flow** | `main` always deployable; PR per change | Most products | — |
| **Release branches** | `main` + `release/x.y` for stabilisation and backports | Versioned libraries/apps supporting several versions | Continuous deploy |
| **Git Flow** | develop/feature/release/hotfix | Scheduled, versioned releases | Anything continuous — it adds friction |

Default: **GitHub flow / trunk-based.** Merge risk grows with branch age; flags decouple
**deploy** from **release**. Every flag has an owner and a removal date.

## 2 · Branch naming

`feat/<short-topic>`, `fix/<issue-or-topic>`, `docs/…`, `chore/…`, `hotfix/<version>`,
`release/<x.y>`. Lowercase, hyphens, no personal names, link the issue number if one exists.

## 3 · Pull request size and flow

- **Aim for < 400 changed lines**; larger → split by concern (preparatory refactor, then
  feature; migration, then code). Stack PRs when needed.
- **Draft PRs** for early feedback; mark ready when CI is green and you have re-read your diff.
- **CI must pass before review time is spent.**
- **Review SLA** agreed (e.g. first response within a working day).
- **Author checklist:** description with why + verification; screenshots for UI; migrations
  and rollback noted; docs/changelog updated; no secrets; tests for the failure path.
- **Reviewer checklist:** correctness; authorisation on the object; input validation; error
  handling; tests meaningful; naming and structure; performance risks (N+1, unbounded);
  accessibility for UI; logs without personal data; backwards compatibility.
- **Disagreement:** resolve by evidence; escalate to an ADR for design decisions.
- Merge with the chosen strategy; delete the branch; link release notes.

## 4 · Conventional Commits and automation

`type(scope)!: subject` — `feat` → minor, `fix` → patch, `!`/`BREAKING CHANGE:` → major.
Tools can compute the next version and generate the changelog from commits; adopt them only
if the team will keep commit discipline (lint in CI, PR-title check when squash-merging).

## 5 · Semantic Versioning in practice

- **Public API** defined (library functions, HTTP API, CLI flags, config schema, events).
- **Major**: removing/changing behaviour incompatibly. **Minor**: additive and compatible.
  **Patch**: bug fixes only. **Pre-release**: `1.2.0-rc.1`; **build metadata** `+sha`.
- `0.y.z`: anything may change — say so; move to `1.0.0` when others depend on it.
- **Deprecate before removing:** announce, warn at runtime, document the replacement, remove
  in the next major after a stated period.
- Applications (not libraries) may use calendar versions or build numbers — be consistent.

## 6 · Changelog

Keep a Changelog structure: `Unreleased`, then versions with `Added / Changed / Deprecated /
Removed / Fixed / Security`. Written for users, not a git log dump. Link comparisons. The
changelog entry **is** the release note source.

## 7 · Release process (repeatable)

```
1  main is green; decide version from the changes (SemVer)
2  Update CHANGELOG (Unreleased → vX.Y.Z with date) and version fields/manifests
3  Run the full validation locally and in CI; run release-readiness for a product launch
4  Merge the release PR
5  Tag the merge commit:   git tag -a vX.Y.Z -m "vX.Y.Z — summary" && git push origin vX.Y.Z
6  Build artefacts in CI from the tag (reproducible); checksums; attestations where available
7  Create the GitHub release with notes from the changelog (gh release create)
8  Deploy via the pipeline; verify the RUNNING version (version endpoint/digest)
9  Announce; watch monitors; keep rollback ready
```

Never retag a published version; publish a patch instead. Keep releases immutable.

## 8 · Hotfixes

Branch from the **release tag** (`hotfix/1.2.1`), fix with a test, review (can be fast but
not skipped), tag `v1.2.1`, deploy, then **merge the fix back to main** so it is not lost.
Record in the changelog and, if security-related, in an advisory.

## 9 · Monorepo practices

Workspace tooling and a single lockfile policy; **path-filtered CI** so unrelated changes
don't run everything; CODEOWNERS per package; independent versioning (changesets-style) or
one version for all — decide and document; shared packages with clear public APIs; build
caching; avoid circular dependencies; keep the root lean.

## 10 · Forks and open-source contributions

Fork → branch → small PR with context → respond to review → sync with upstream
(`git remote add upstream …; git fetch upstream`). Read CONTRIBUTING; open an issue before
a large change; respect licences. Work in forks counts only once merged upstream.

## 11 · Governance for teams

CODEOWNERS for sensitive paths; ADRs for decisions; written merge strategy; on-call/release
captain; protected environments for production; periodic permission review (remove stale
access); security contact; PR template; definition of done
(`project-lifecycle/templates/definition-of-done.md`); metrics: lead time, PR age, change
failure rate, time to restore.
