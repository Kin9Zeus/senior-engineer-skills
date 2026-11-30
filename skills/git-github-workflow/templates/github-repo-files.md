# GitHub repository files

Copy each block to the path shown. Replace `<...>`. **Pin actions to a full commit SHA**:
resolve it yourself (`gh api repos/<owner>/<action>/commits/<tag> -q .sha`) — never paste
a SHA you did not verify. Check current GitHub documentation for syntax and options.

---

## `.github/CODEOWNERS`

```
# Default owner for everything
*                       @<owner-or-team>

# Sensitive paths need an owner's review
/.github/               @<security-or-lead>
/infra/                 @<platform-team>
/src/auth/              @<security-or-lead>
/src/billing/           @<billing-owner>
/db/migrations/         @<data-owner>
```

## `.github/dependabot.yml`

```yaml
version: 2
updates:
  - package-ecosystem: "npm"          # or pip, composer, gomod, cargo, maven, nuget, bundler …
    directory: "/"
    schedule: { interval: "monthly" }
    open-pull-requests-limit: 3
    groups:
      minor-and-patch:
        update-types: ["minor", "patch"]
    ignore:
      - dependency-name: "*"
        update-types: ["version-update:semver-major"]   # majors are done by hand, deliberately
  - package-ecosystem: "github-actions"
    directory: "/"
    schedule: { interval: "monthly" }
    groups:
      actions:
        patterns: ["*"]
```

## `.github/workflows/ci.yml`

```yaml
name: CI
on:
  pull_request:
  push:
    branches: [main]
permissions:
  contents: read
concurrency:
  group: ci-${{ github.ref }}
  cancel-in-progress: true
jobs:
  test:
    runs-on: ubuntu-latest
    timeout-minutes: 15
    steps:
      - uses: actions/checkout@<full-commit-sha>        # v<major> — pinned
      - uses: actions/setup-node@<full-commit-sha>      # adapt to your stack
        with:
          node-version-file: ".nvmrc"
          cache: npm
      - run: npm ci                                      # install from the lockfile
      - run: npm run lint
      - run: npm run typecheck
      - run: npm test -- --ci
      - run: npm run build
      - run: npm audit --omit=dev --audit-level=high     # read the real output
  secrets:
    runs-on: ubuntu-latest
    timeout-minutes: 10
    steps:
      - uses: actions/checkout@<full-commit-sha>
        with: { fetch-depth: 0 }                         # scan history
      # run your chosen secret scanner here (gitleaks / trufflehog), pinned by SHA
```

Add the status badge to the README **only after this is green on `main`**.

## `.github/ISSUE_TEMPLATE/bug_report.yml`

```yaml
name: Bug report
description: Something is not working
labels: ["bug"]
body:
  - type: markdown
    attributes: { value: "Please do not include secrets, tokens or personal data." }
  - type: input
    id: version
    attributes: { label: Version / commit, placeholder: "v1.2.0 or abc1234" }
    validations: { required: true }
  - type: textarea
    id: steps
    attributes: { label: Steps to reproduce, description: "Numbered, minimal." }
    validations: { required: true }
  - type: textarea
    id: expected
    attributes: { label: Expected vs actual behaviour }
    validations: { required: true }
  - type: textarea
    id: env
    attributes: { label: Environment, placeholder: "OS, browser/runtime versions" }
```

## `.github/ISSUE_TEMPLATE/config.yml`

```yaml
blank_issues_enabled: false
contact_links:
  - name: Report a security vulnerability
    url: https://github.com/<owner>/<repo>/security/advisories/new
    about: Please report vulnerabilities privately, not as public issues.
```

## `.gitignore` starter (trim to your stack)

```gitignore
# secrets and local config
.env
.env.*
!.env.example
*.pem
*.key
# dependencies and build output
node_modules/
vendor/
dist/
build/
.next/
target/
__pycache__/
.venv/
# tests and coverage
coverage/
# editor / OS
.idea/
.vscode/*
!.vscode/extensions.json
.DS_Store
Thumbs.db
# logs and local data
*.log
*.sqlite
```

## `.gitattributes` starter

```gitattributes
* text=auto eol=lf
*.sh   text eol=lf
*.ps1  text eol=crlf
*.bat  text eol=crlf
*.png  binary
*.jpg  binary
*.pdf  binary
# keep language stats meaningful
dist/**   linguist-generated
vendor/** linguist-vendored
```

## Ruleset checklist (Settings → Rules → Rulesets)

- Target: default branch · Enforcement: Active
- [x] Restrict deletions   [x] Block force pushes
- [x] Require a pull request (approvals: 0 for a solo maintainer; ≥ 1 with a second reviewer)
- [x] Require status checks: `test`, `secrets`
- [ ] Require signed commits / linear history / merge queue (team choice)
- Tag ruleset for `v*`: restrict deletions and updates
- Verify by trying a direct push and a force push from a scratch clone
