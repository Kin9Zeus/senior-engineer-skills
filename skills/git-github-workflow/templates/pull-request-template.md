# Pull request template

Copy the block below to `.github/PULL_REQUEST_TEMPLATE.md`.

```markdown
## What and why

<!-- What changes, and why now. Link the issue: Closes #123 -->

## How it was verified

<!-- Commands run, tests added, screenshots for UI. "Tests pass" alone is not enough. -->
- [ ] Tests added/updated (including the failure path)
- [ ] Ran locally / on the preview deployment
- [ ] Cross-user / permission case checked (if it touches user-owned data)

## Risk and rollback

<!-- What could go wrong? Migrations? Feature flag? How do we undo this? -->

## Checklist

- [ ] One logical change; the diff is easy to review
- [ ] No secrets, tokens or personal data in code, logs or screenshots
- [ ] Docs / changelog / ADR updated if behaviour or a decision changed
- [ ] Accessibility checked for UI changes (keyboard, labels, contrast)
- [ ] Dependencies: new ones justified (size, licence, maintenance, audit)
- [ ] Breaking change? Noted with `BREAKING CHANGE:` and upgrade steps
```

Guidance for authors: keep PRs small, push early as a draft, read your own diff first, and
reply to every review comment. Guidance for reviewers: correctness, authorisation, input
validation, error handling, tests that would fail without the change, readability,
performance risks, accessibility.
