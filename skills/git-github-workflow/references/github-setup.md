# GitHub setup and settings

A checklist for a repository that looks — and is — maintained. Setting names and
availability vary by plan and over time: **verify in the current GitHub Docs**, and read a
setting back (UI or `gh api`) after changing it.

Outward-facing steps (visibility, releases, settings) need the owner's explicit yes.

---

## 1 · Create it

```bash
# private first; no secrets, no client data
gh repo create <name> --private --source=. --remote=origin --description "<one line>"
git push -u origin main
```

Names: lowercase kebab-case, descriptive, no noise suffixes. Renaming later breaks links,
deploy integrations and clones — avoid unless necessary.

## 2 · Repository identity (public repos)

- **Description** (one line), **topics** (8–10, discoverable terms), **homepage** (live
  site, `https`, verified to respond).
- **Social preview image** (1280×640) — uploaded in settings (the CLI cannot upload it).
- Disable empty **Wiki / Projects / Discussions** tabs unless used.
- Features you do use (Issues, Discussions) should have templates and a response habit.

## 3 · Community and legal files (root or `.github/`)

| File | Purpose |
|---|---|
| `README.md` | What it is, a hero/screenshot, badges that are true, quick start, config table, architecture sketch, licence |
| `LICENSE` | Explicit. Open source only if intended; otherwise "all rights reserved" stated |
| `SECURITY.md` | How to report vulnerabilities privately, scope, response times (`templates/security-policy.md`) |
| `CONTRIBUTING.md` | How to set up, test, submit; only if others contribute |
| `CODE_OF_CONDUCT.md` | If you accept community contributions |
| `CODEOWNERS` | Review ownership for sensitive paths |
| `.github/PULL_REQUEST_TEMPLATE.md` | What/why/how verified/risk |
| `.github/ISSUE_TEMPLATE/*.yml` | Issue forms for bug reports and requests |
| `CHANGELOG.md` | Human-readable history |
| `.github/dependabot.yml` | Update policy |
| `.github/workflows/*.yml` | CI and automation |

Skip boilerplate nobody will use on solo/portfolio repos.

## 4 · Rulesets (branch and tag protection)

Create a **branch ruleset** targeting the default branch:
- Restrict **deletions** and **force pushes**
- **Require a pull request** (approvals only if a second reviewer exists; solo → 0 and
  bypass for yourself if needed)
- **Require status checks** (name the CI jobs) — and "up to date" if merge races matter
- Optional: require signed commits, linear history, code-owner review, merge queue
- **Tag ruleset** for `v*` tags: block deletion and update

Test it: attempt a direct push and a force-push from a scratch clone and confirm they
are refused. Read the rules back to verify.

## 5 · Security features

Enable (where available): **Dependabot alerts**, **Dependabot security updates**,
**secret scanning** and **push protection**, **private vulnerability reporting**, **code
scanning** (CodeQL default setup for supported languages). Review alerts weekly; each one
is either fixed, dismissed with a reason, or ticketed with an owner and date.
Add **branch/tag rules** and **required reviews for workflow changes** (CODEOWNERS on
`.github/`).

## 6 · Actions settings and hardening

- Settings → Actions: default workflow token permissions **read-only**; require approval
  for workflows from first-time/outside contributors; restrict allowed actions to
  GitHub-owned and verified creators or an allowlist; consider requiring SHA pinning where
  the policy exists.
- Workflow files: top-level `permissions: contents: read`; per-job escalation; pinned SHAs;
  no `pull_request_target` with fork code; inputs via env, not interpolated into scripts;
  `timeout-minutes`; `concurrency`.
- **Secrets & variables:** repository vs environment secrets; production secrets only in a
  protected **environment** with required reviewers and branch restrictions; prefer **OIDC**
  to cloud over stored keys; rotate on a schedule; audit who can edit workflows.
- **Self-hosted runners:** avoid on public repos; ephemeral and isolated if used.
- Caches and artefacts: don't cache secrets; limit retention.

## 7 · Environments and deployments

Define `staging` and `production` environments: required reviewers for production, wait
timers if useful, environment-specific secrets and URLs. Deploy from tags or `main` via a
workflow that uses OIDC. **The hosting platform's own dashboard is the source of truth for
whether a deploy succeeded** — GitHub's deployment status can disagree. Clean obsolete
deployment entries deliberately.

## 8 · Issues, labels and projects

Issue forms with required fields (version, steps, expected/actual); a small label set
(`bug`, `feature`, `docs`, `good first issue`, `security` handled privately, priority, status);
milestones for releases; a triage routine; a project board only if you will keep it
current. Link PRs to issues (`Closes #N`).

## 9 · Releases

`gh release create vX.Y.Z --title "..." --notes-file notes.md` from an annotated tag whose
CI is green; attach artefacts and checksums; consider **immutable releases** and
**artifact attestations** for shipped binaries (check current docs for how to enable).
Notes come from the changelog with **verified** facts (`templates/release-notes.md`).

## 10 · GitHub Pages and docs

Pages from a branch or Actions artefact; custom domain with HTTPS enforced; no secrets in
the repo that feeds it; a 404 page; correct base path; keep generated output out of the
source branch if built by Actions.

## 11 · Organisation and team settings (if applicable)

Org-wide rulesets, required 2FA (phishing-resistant for admins), SSO, base permissions
**read**, teams over individuals, outside-collaborator policy, audit log streaming,
fine-grained PATs with expiry, GitHub Apps over personal tokens for automation, a break-
glass owner account, offboarding checklist (revoke tokens, SSH keys, app access).

## 12 · Personal access tokens and keys

Prefer SSH keys with passphrases, credential managers, **fine-grained PATs** with the
minimum scopes and an expiry; never embed tokens in URLs/scripts/CI logs; rotate on
suspicion (`security-incident-response`); review authorised OAuth apps and SSH/deploy keys
periodically.

## 13 · The profile README (optional)

A repo named like your username shows its README on your profile. Keep it short and
true: who you are, what you build, links, pinned projects, contact (a role address).
Images/SVG render without scripts or external fonts — keep animation decorative; edit via
PR like any repo.

## 14 · Verify the setup

```bash
git clone <url> /tmp/fresh && cd /tmp/fresh      # a fresh clone, as a stranger would
# follow the README exactly; it should work in ~15 minutes
gh repo view --json description,homepageUrl,repositoryTopics,visibility
gh api repos/<owner>/<repo>/rulesets                # rules present
gh run list --limit 3                                # CI green
bash skills/git-github-workflow/scripts/git-hygiene.sh .
```
