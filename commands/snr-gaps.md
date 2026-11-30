---
description: Completeness sweep — find what a project never considered (not just what is wrong): legal pages, backups, empty states, rate limits, accessibility, SEO/GEO, rotation readiness, support, docs. Ranked by risk with the skill that closes each gap.
argument-hint: "[path or URL — default: the current project]"
---

# Gap Sweep

Target: **$ARGUMENTS** (default: this project).

Load `project-lifecycle` and use its `references/coverage-matrix.md` and
`references/hidden-requirements.md`. Only review what the user owns or is authorised to
assess; a live URL check is a handful of GET requests, no crawling.

## Run

```
bash skills/project-lifecycle/scripts/coverage-scan.sh .        # artefact presence — leads
bash skills/git-github-workflow/scripts/git-hygiene.sh .        # repository health — leads
```

Then, for the project's type (`references/project-types.md`), walk **every matrix row and
every relevant hidden-requirement group** and look for evidence. **Grep for the mitigating
control before reporting a gap.** For a large sweep run `snr-gap-hunter`, and for depth
`snr-ux-reviewer`, `snr-frontend-auditor`, `snr-backend-auditor`, `snr-security-auditor`
in parallel (this command authorises it).

## Classify each gap

*Unaddressed* (nobody decided) · *Decided-not-recorded* · *Partially done* · *Deferred*
(recorded). Rank by risk × cost-to-fix-later — security, data loss, legal/privacy and
accessibility first; things that are expensive to retrofit (tenancy, deletion path, i18n,
auth model, API versioning) rank high.

## Output

```markdown
## Sweep summary    type · what it holds · rows and groups swept
### <Gap> — P1
**Domain** T2 · **Status** Unaddressed · **Evidence** looked in … found …
**Why** <concrete consequence> · **Close it** <smallest step> — skill — template
**Verify** <check that proves it closed>
## What I could not verify
```

Never claim the project is "complete" or "flawless" — state what was swept and what was
not. Offer to turn the gaps into the phase plan (`/snr-phase`).
