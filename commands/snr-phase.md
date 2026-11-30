---
description: Phase gate review — where the project really is, the coverage matrix with evidence for every row, what is missing or never considered, and the next phase. Use at any time to check progress or before moving on.
argument-hint: "[phase number or name, or blank for the current phase]"
---

# Phase Gate Review

Phase: **$ARGUMENTS** (default: the project's current phase).

Load `project-lifecycle`. Run the read-only baseline first:

```
bash skills/project-lifecycle/scripts/coverage-scan.sh .      # PowerShell: coverage-scan.ps1
```

Its output is **leads**, not findings. Then read `docs/project/PHASES.md` (if it exists),
the README, CI, manifests, tests, migrations, docs and ADRs.

## Do this

1. **Where is the project really?** A repo with code and no PRD is in phase 5 with phases
   0–4 *unrecorded* — say so and fill the matrix backwards.
2. **Fill the coverage matrix.** Each row ✅ with a concrete evidence path, ➖ with a reason
   the user agrees to, ⏳ with owner and date, or ❓. **No evidence = ❓.**
3. **Walk the exit gate** of the phase (`references/phases.md`) and every earlier gate the
   project claims to have passed.
4. **Verdict:** PASS · PASS WITH DEFERRALS · BLOCKED — and why.
5. **Gaps by risk**, each with: what is missing → why it matters concretely → smallest step
   to close → closing skill → how to verify.
6. **Next phase:** goal, the three most important artefacts, questions for the owner.

Optionally run the `snr-project-guide` agent for a read-only second pass, or
`snr-gap-hunter` for an omission sweep.

## Output

```markdown
## Gate review — Phase N · <name>
**Verdict**   PASS | PASS WITH DEFERRALS | BLOCKED
**Evidence**  <files/ADRs/URLs>
**Matrix**    33 rows: ✅ x · ➖ y · ⏳ z · ❓ w
**Deferred**  <item — owner — date — risk meanwhile>
**Blockers**  <or none>
**Next**      Phase N+1 — I will need: …
**What I could not verify**
```

Update `docs/project/PHASES.md` with the new marks and the gate record (with the user's
go-ahead).
