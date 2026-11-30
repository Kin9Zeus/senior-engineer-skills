# Release notes template

Write from the CHANGELOG entry. Every number and claim is **verified against the code or
the CI run** — never remembered. One-line "first release" notes look unfinished.

```markdown
## vX.Y.Z — <short, specific title>

<One or two sentences: what this release is and who should care.>

### Highlights
- <User-visible change, in plain words, with the benefit>
- <…>

### Added / Changed / Fixed / Security
- **Added** — …
- **Changed** — … (note behaviour differences)
- **Fixed** — … (link issues: #123)
- **Security** — … (advisory link if applicable; never include exploit detail before users
  can update)

### Breaking changes and upgrade steps
1. <Exactly what to change, with a before/after snippet>
2. <Migration command, if any>

### Deprecations
- <what, replacement, removal planned in vX+1>

### Known issues
- <honest list, with workarounds>

### Verification
- CI: <link to the green run> · Tests: <n> passing · Build: reproducible from tag
- Artefacts: <checksums / attestation links>

**Full changelog:** <compare link vPREV…vX.Y.Z>
```

Create with:

```bash
git tag -a vX.Y.Z -m "vX.Y.Z — <title>" && git push origin vX.Y.Z
gh release create vX.Y.Z --title "vX.Y.Z — <title>" --notes-file RELEASE_NOTES.md --verify-tag
```
