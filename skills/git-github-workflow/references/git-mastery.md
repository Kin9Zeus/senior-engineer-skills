# Git mastery

The commands and mental model that make Git boring and safe. Check `git help <command>`
for your installed version's exact flags.

---

## 1 · The mental model

```
working tree ──git add──▶ index (staging) ──git commit──▶ local history ──git push──▶ remote
      ▲                                                        │
      └────────── git restore / switch / checkout ◀────────────┘   git fetch/pull ◀── remote
```

- A **commit** is an immutable snapshot with a parent pointer. A **branch** is just a
  movable label on a commit. `HEAD` is "where you are".
- **Nothing committed is truly lost** for a while: `git reflog` lists where `HEAD` has
  been. Uncommitted changes *can* be lost — commit or stash before risky operations.
- **Published history is shared.** Rewriting commits others have pulled forces everyone to
  recover. Rewrite only your own unpublished work.

## 2 · Everyday commands

```bash
git status -sb                         # where am I, what changed
git switch -c feat/search              # new branch      (older: git checkout -b)
git add -p                             # stage hunks deliberately
git diff --staged                      # review exactly what will be committed
git commit                             # message in the editor (subject + why)
git show --stat HEAD                   # verify the commit contains what you intended
git fetch --prune                      # update remote info, drop deleted remote branches
git pull --ff-only                     # fail rather than create surprise merges
git push -u origin feat/search         # first push of a branch
git log --oneline --graph --decorate -20
git restore path/file                  # discard working-tree changes to a file
git restore --staged path/file         # unstage
git stash push -m "wip"  /  git stash pop
```

Sensible config (once per machine):

```bash
git config --global init.defaultBranch main
git config --global pull.ff only            # or pull.rebase true, by team choice
git config --global fetch.prune true
git config --global rerere.enabled true     # remember conflict resolutions
git config --global push.autoSetupRemote true
git config --global core.autocrlf input     # Linux/macOS; "true" on Windows unless .gitattributes governs
```

## 3 · Merge vs rebase

- **Merge** records that two lines of work joined; safe on shared branches.
- **Rebase** replays your commits on a new base for a **linear** history; rewrites your
  commits. Rule: **rebase your own unpublished branch onto main; never rebase a branch
  others are using.**
- To tidy a local branch: `git rebase -i main` (squash fixups, reword). Or commit with
  `git commit --fixup <sha>` and later `git rebase -i --autosquash main`.
- After rewriting a branch you already pushed (your own PR branch): use
  `git push --force-with-lease` (refuses if someone else pushed), never plain `--force`.

## 4 · Resolving conflicts

1. `git status` — see conflicted files.
2. Open each; markers `<<<<<<<`, `=======`, `>>>>>>>` show both sides. Decide the correct
   combined result — often neither side verbatim.
3. Remove markers, run the tests/build.
4. `git add` the files, then `git merge --continue` / `git rebase --continue`.
5. Abort if lost: `git merge --abort` / `git rebase --abort`.
Prevent: small branches, frequent `git fetch` + merge/rebase from main, agreed formatting
(formatter in CI), `rerere`.

## 5 · Undoing things — pick the safe tool

| Goal | Command | Safe on pushed history? |
|---|---|---|
| Undo a commit by adding its inverse | `git revert <sha>` | **Yes** |
| Change the last commit (message/files) | `git commit --amend` | No (unless unpushed) |
| Move branch back, keep changes | `git reset --soft <sha>` | Only unpushed |
| Move branch back, unstage changes | `git reset --mixed <sha>` | Only unpushed |
| Move branch back, **discard** changes | `git reset --hard <sha>` | Only unpushed; **destroys uncommitted work** |
| Recover "lost" commits | `git reflog` → `git switch -c rescue <sha>` | n/a |
| Restore one file from a commit | `git restore --source=<sha> path` | Yes |
| Throw away all local changes | `git restore .` / `git clean -fd` (review with `-n` first) | Destroys untracked files |

Before any destructive command, run `git status` and consider `git stash` or a temporary
branch as a bookmark.

## 6 · Finding bugs and history

```bash
git bisect start; git bisect bad; git bisect good <known-good>   # binary search
git bisect run ./test.sh                                         # automate with a failing test
git log -S"functionName" --oneline          # who added/removed this string
git log -p -- path/file                     # history of a file
git blame -w -C path/file                   # who last changed each line (ignore whitespace/moves)
git log --author=... --since=... --stat
```

## 7 · Working on several things — worktrees

`git worktree add ../hotfix hotfix/1.2.1` checks out another branch in a second folder
sharing one repository — no stashing, no re-cloning. Remove with `git worktree remove`.

## 8 · Cherry-pick and backports

`git cherry-pick <sha>` applies one commit elsewhere (hotfix onto a release branch). Prefer
merging whole branches; use cherry-pick for backports and note the source commit
(`-x` records it).

## 9 · Rewriting history safely (only when necessary)

Needed for: a leaked secret, a huge file, removing sensitive data. **Rotate the secret
first** — history rewriting does not un-leak anything already cloned.

```
1  Rotate / revoke the exposed credential (it is already compromised)
2  Back up: git clone --mirror <repo> backup.git
3  Use git filter-repo (preferred) or BFG on a fresh clone:
      git filter-repo --path .env --invert-paths
4  Review: git log --all -- .env  (must be empty) and re-scan the history
5  Force-push all branches and tags (with coordination); protect against re-push
6  Everyone re-clones (old clones still contain the data)
7  Ask the host to purge cached views/forks where possible; assume exposure
```

Never do this on a repo others depend on without telling them first.

## 10 · .gitignore, .gitattributes, line endings, executables

- `.gitignore` from day one: env files, dependencies, build output, logs, coverage, editor and
  OS files, secrets, local databases. Use a template for your stack, then trim.
  If a file is **already tracked**, ignoring it changes nothing — `git rm --cached` removes
  it from the index (ask first: others' next pull deletes it from their trees).
- `.gitattributes`: `* text=auto eol=lf` (or per-type rules), mark binaries, mark generated
  or vendored paths `linguist-generated`/`linguist-vendored`, enforce `*.sh text eol=lf`
  (a CRLF shebang fails on Linux).
- **Executable bit:** `git ls-files -s '*.sh'` should show `100755`. On Windows set it with
  `git update-index --add --chmod=+x path`.
- Check line-ending state with `git ls-files --eol`.

## 11 · Hooks and automation

Local hooks (`.git/hooks`, or a framework such as pre-commit/husky/lefthook) run lint,
format, secret scan and fast tests before commit/push. They are a convenience, **not** a
control — anyone can skip them; CI is the enforcement. Commit the hook config and make
installation part of the README.

## 12 · Large files, submodules, monorepos

- **Git LFS** for large binaries that must be versioned (design files, models); otherwise
  store artefacts outside Git. Know that LFS has quotas/costs on hosts.
- **Submodules** pin another repo at a commit; powerful but confusing — prefer package
  dependencies; if used, document `git submodule update --init --recursive`.
- **Monorepos:** one repo, many packages — use workspace tooling, path-filtered CI, CODEOWNERS
  per directory, and conventions for versioning per package. Don't adopt one without a
  reason (shared code, atomic changes).
- **Shallow/partial clones** (`--depth`, `--filter=blob:none`) speed up CI and huge repos.

## 13 · Signed commits and identity

Configure `user.name`/`user.email` per repo if you use several identities (and use an
address you are happy to make public, or the host's no-reply address). Signed commits
(SSH or GPG) prove authorship; consider requiring them where provenance matters. Use SSH
keys or a credential manager — never put a token in a remote URL.

## 14 · Habits that prevent most trouble

- Commit small and often on a branch; push so work is backed up.
- `git status` before and after anything unusual.
- Read your own diff (`git diff --staged`) before committing.
- Pull/fetch before starting work; keep branches short-lived.
- Never `git add .` blindly in a messy tree — stage deliberately.
- Make the first commit boring and correct (ignore file, license, README).
- When unsure, make a branch as a bookmark, then experiment.
