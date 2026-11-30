---
description: Git and GitHub done professionally — set up or repair a repository (ignore files, ruleset, CI, Dependabot, templates, releases), review commit and branch hygiene, recover from mistakes, and pass the gate before making a repo public.
argument-hint: "[task: 'set up' | 'audit' | 'release vX.Y.Z' | 'undo …' | 'make public' — or describe the problem]"
---

# Git and GitHub

Task: **$ARGUMENTS** (default: audit this repository).

Load `git-github-workflow`. **Outward-facing or irreversible steps need explicit
confirmation each time:** making a repository public, pushing to a branch that auto-deploys,
force-pushing, publishing a release, deleting branches or tags, changing repository or
organisation settings. State exactly what will happen and wait for a clear yes.

## Audit (default)

```
bash skills/git-github-workflow/scripts/git-hygiene.sh .       # PowerShell: git-hygiene.ps1
```

Leads, not findings. Then read the workflows, `.gitignore`, `.gitattributes`, templates,
tags and recent history. Server-side settings (rulesets, required checks, secret scanning,
push protection, vulnerability reporting) cannot be seen locally — check them with
`gh api` or the Settings pages and report what you could not read.

## Set up / repair

Order: create **private** → `.gitignore`, `.gitattributes`, LICENSE, README, SECURITY.md →
first commit on `main` → everything after via branches and PRs → ruleset (no force-push or
deletion; required checks; approvals only if a second reviewer exists) → CI + Dependabot +
secret scanning/push protection → PR template, issue forms, CODEOWNERS for sensitive paths →
verify with a fresh clone. Templates in `templates/`.

## Commits and PRs

One logical change per commit; subject ≤ 72 chars in the imperative; the body says *why*;
match the repo's style and language. After every commit run `git show --stat HEAD` and
confirm it contains exactly what was intended. Prefer branch → PR → merge; delete merged
branches only. Never rewrite published history for cosmetics.

## Before anything goes public (gate)

Scan the **whole history** for secrets (a dedicated scanner plus
`security-hardening/scripts/secret-scan.sh`); a found secret is **rotated first**, then
history is cleaned — never "fixed" by deleting the file. No personal or client data; the
right to publish confirmed; licence decided; no large binaries; README facts verified.
Then ask the owner for an explicit yes.

## Releases

SemVer tag on a green commit (`git tag -a vX.Y.Z`), changelog entry → release notes with
verified facts (`templates/release-notes.md`), `gh release create … --verify-tag`.

## Output

Findings as **where → what is wrong → consequence → exact fix → how to verify**, P0 first,
and **What I could not verify**.
